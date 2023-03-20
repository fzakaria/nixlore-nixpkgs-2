From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: allow substitutions and remote building.
Date: Mon, 20 Mar 2023 15:20:40 +0000
Message-ID: <222136.rc1142289722@nixpkgs.nixlore.dev>
In-Reply-To: <222136.rc1142133514@nixpkgs.nixlore.dev>
References: <222136@nixpkgs.nixlore.dev> <222136.rc1142133514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222136#discussion_r1142289722
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -132,13 +132,12 @@ rec {
>      , destination ? ""   # relative path appended to $out eg "/bin/foo"
>      , checkPhase ? ""    # syntax checks, e.g. for scripts
>      , meta ? { }
> +    , allowSubstitutes ? false
> +    , preferLocalBuild ? true

Oops, forgot to inherit these below. Fixed!
