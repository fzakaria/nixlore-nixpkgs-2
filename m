From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 16:14:42 +0000
Message-ID: <152936.rc777570320@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777570320
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +  xbyak-src = fetchFromGitHub {
> +    owner = "herumi";
> +    repo = "xbyak";
> +    rev = "c306b8e5786eeeb87b8925a8af5c3bf057ff5a90";
> +    sha256 = "13l5yyaf67h6s0zlzksah4rybv4xsl1a7939frvwahxch88wfslr";
> +  };
> +  # Last updated Thu, 28 Oct 2021 12:43:04 GMT from https://api.citra-emu.org/gamedb/
> +  compat-src = ./compatibility_list.json;

Good find! I'll be copying this for yuzu :)
