From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 08 Sep 2020 05:26:00 +0000
Message-ID: <91295.c688625731@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-688625731
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this to work on my rpi3 and my rpi4, but only by copying the changed files locally and then commenting out the two lines about shellcheck in `raspberrypi-builder.nix`. If it's not absolutely necessary to make the other changes function, can we remove it and try it again in a later PR? I'd love to see the other changes here merged, and I'd hate for it to be blocked over something that can be done later.
