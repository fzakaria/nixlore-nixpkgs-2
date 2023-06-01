From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 10:02:27 +0000
Message-ID: <234428.rc1212909240@nixpkgs.nixlore.dev>
In-Reply-To: <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1212909240
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, please-cli
> +, stdenv
> +, testers
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "please";
> +

`name` is implicitly set from `pname` and `version`, do not set it explicitly.
