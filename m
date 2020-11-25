From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {fprintd,libfprint}-tod: init, plus libfprint-2-tod1-goodix: init at 0.0.6
Date: Wed, 25 Nov 2020 17:22:05 +0000
Message-ID: <104915.c733842652@nixpkgs.nixlore.dev>
In-Reply-To: <104915@nixpkgs.nixlore.dev>
References: <104915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104915#issuecomment-733842652
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't run this exact expression on the laptop with the sensor yet. For future readers, something like:

    FP_TOD_DRIVERS_DIR=${libfprint-2-tod1-goodix}/usr/lib/libfprint-2/tod-1/ 

is how you load the driver. You can debug with`G_MESSAGES_DEBUG=all`. For internet searchers, if you run with `G_DEBUG=all` you're forcing glib in to strictly resolving symbols causing `undefined symbol: LivenssDetection`.
