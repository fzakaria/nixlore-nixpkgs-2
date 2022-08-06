From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Sat, 06 Aug 2022 18:40:30 +0000
Message-ID: <184550.rc939560289@nixpkgs.nixlore.dev>
In-Reply-To: <184550.patch.5a16270c23e9@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.patch.5a16270c23e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r939560289
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rsactftool/default.nix b/pkgs/tools/security/rsactftool/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, python3, sage, yafu, makeWrapper }:

Could you split these over multiple lines?
