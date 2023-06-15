From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.12.0 -> 4.13.0
Date: Thu, 15 Jun 2023 21:26:31 +0000
Message-ID: <237986.rc1231552203@nixpkgs.nixlore.dev>
In-Reply-To: <237986.patch.5a27d7f4f292@nixpkgs.nixlore.dev>
References: <237986@nixpkgs.nixlore.dev> <237986.patch.5a27d7f4f292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237986#discussion_r1231552203
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -57,14 +57,15 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "code-server";
> -  version = "4.12.0";
> +  version = "4.13.0";
> +  commit = "2798322b03e7f446f59c5142215c11711ed7a427";

Since `commit` is not an attribute of `mkDerivation`, I would move it inside the `let/in` clause up there. WDYT ?
