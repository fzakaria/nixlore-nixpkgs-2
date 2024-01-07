From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 20:49:12 +0000
Message-ID: <247256.rc1444070268@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444016173@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444016173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444070268
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp-with-audio-pipewire.nix b/nixos/tests/xrdp-with-audio-pipewire.nix
> @@ -0,0 +1,89 @@
> +# This test is expected to fail at the end because Pipewire can't run

I removed the test

Me, or someone else can add something like this when integrating pipewire-module-xrdp.
