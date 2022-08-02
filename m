From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 14:55:20 +0000
Message-ID: <184488.rc935700233@nixpkgs.nixlore.dev>
In-Reply-To: <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935700233
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +, fmt_8
> +, nlohmann_json
> +, xlibsWrapper
> +, yara
> +}:
> +
> +let
> +  # when bumping the version, check if imhex has gotten support for the capstone version in nixpkgs

Could we comment the compatible version or update it?
