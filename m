From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/graphics: replace name with pname&version
Date: Thu, 12 Aug 2021 22:22:32 +0000
Message-ID: <133649.rc688123296@nixpkgs.nixlore.dev>
In-Reply-To: <133649.rc688120981@nixpkgs.nixlore.dev>
References: <133649@nixpkgs.nixlore.dev> <133649.rc688120981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133649#discussion_r688123296
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/escrotum/default.nix b/pkgs/tools/graphics/escrotum/default.nix
> @@ -2,7 +2,8 @@
>  }:
>  
>  with python2Packages; buildPythonApplication {
> -  name = "escrotum-2019-06-10";
> +  pname = "escrotum";
> +  version = "unstable-2019-06-10";

my understanding was:
if `name` is present use it, parse it, ...
else look for `pname` and `version`
if i look at the [package search](https://search.nixos.org/packages?channel=21.05&show=escrotum&from=0&size=50&sort=relevance&query=escrotum) there is a breaking change if i would have the `-unstable` in the `pname`.
but correct me if i am wrong.
