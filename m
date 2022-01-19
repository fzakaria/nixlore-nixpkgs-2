From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ets: init at 0.2.1
Date: Wed, 19 Jan 2022 08:41:58 +0000
Message-ID: <155076.rc787479111@nixpkgs.nixlore.dev>
In-Reply-To: <155076.rc787393071@nixpkgs.nixlore.dev>
References: <155076@nixpkgs.nixlore.dev> <155076.rc787393071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155076#discussion_r787479111
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ets/default.nix b/pkgs/tools/misc/ets/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zmwangx";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-XWIDo5msTMTLr60x1R9cwsiZIDG6G+uHWx8idt4F2iA=";
> +  };
> +
> +  patches = [ ./go-mod.patch ];

Thanks for pointing out fetchpatch
