From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Sat, 20 Aug 2022 17:00:05 +0000
Message-ID: <172194.rc950717177@nixpkgs.nixlore.dev>
In-Reply-To: <172194.rc879832682@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.rc879832682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950717177
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  owner = "mnxn";
> +in
> +buildDunePackage rec {
> +  pname = "promise_jsoo";
> +  version = "0.3.1";
> +  minimumOCamlVersion = "4.02";
> +  useDune2 = lib.versionAtLeast ocaml.version "4.08";

Outdated due to newer commits
