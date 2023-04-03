From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: 0.14.0 -> 0.14.3
Date: Mon, 03 Apr 2023 18:26:30 +0000
Message-ID: <224425.rc1156308039@nixpkgs.nixlore.dev>
In-Reply-To: <224425.rc1155780040@nixpkgs.nixlore.dev>
References: <224425@nixpkgs.nixlore.dev> <224425.rc1155780040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224425#discussion_r1156308039
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -15,13 +16,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "sherlock";
> -  version = "0.14.0";
> +  version = "0.14.3";

Using `sherlock --version` still returns `0.14.3` as of the last commit in that commit comparison link. 🤔
