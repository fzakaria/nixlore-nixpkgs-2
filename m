From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: install gstreamer plugins
Date: Wed, 23 Dec 2020 23:37:52 +0000
Message-ID: <107489.c750572984@nixpkgs.nixlore.dev>
In-Reply-To: <107489@nixpkgs.nixlore.dev>
References: <107489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107489#issuecomment-750572984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If these are just extra GStreamer elements, an app would have to explicitly incorporate them into its pipeline. And then adding them to each app through wrapper would be better.  If they include some extension point that introduces new codecs (not sure how that works but both are looked up using that env var), it might make sense to install them globally, though personally I am not a fan of global environment variables.
