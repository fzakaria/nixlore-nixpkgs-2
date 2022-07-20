From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 11:35:26 +0000
Message-ID: <182196.rc925497796@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925492015@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925492015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925497796
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    openssl_1_1
> +    libX11
> +    libICE
> +    libSM
> +    icu
> +  ];
> +
> +  unpackPhase = ''unzip -qq ${src}/ILSpy-linux-x64-Release.zip'';

Agreed. The build system used by this project is unfortunately significantly convoluted to get running in nix build and has no existing example of use in nixpkgs. I gave up after trying out many different integration strategies, but if someone else has the experience with either end of that equation to get it to work, that would of-course be grand :)
