From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Mon, 24 Aug 2020 02:06:50 +0000
Message-ID: <93543.rc475305820@nixpkgs.nixlore.dev>
In-Reply-To: <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r475305820
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cffi
> +    pa-ringbuffer
> +    sounddevice
> +  ];
> +
> +  meta = {
> +    description = "Reliable low-latency audio playback and recording with Python, using PortAudio via the sounddevice module";
> +    homepage = "https://python-rtmixer.readthedocs.io/en/0.1.1/";

This shouldn't include the version number
