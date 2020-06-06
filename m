From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 2.8.0 -> 2.8.1
Date: Sat, 06 Jun 2020 22:41:08 +0000
Message-ID: <89704.rc436306282@nixpkgs.nixlore.dev>
In-Reply-To: <89704.patch.7a48f6871b4e@nixpkgs.nixlore.dev>
References: <89704@nixpkgs.nixlore.dev> <89704.patch.7a48f6871b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89704#discussion_r436306282
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/pkg.nix b/pkgs/development/python-modules/buildbot/pkg.nix
> @@ -2,11 +2,11 @@
>  
>  buildPythonPackage rec {
>    pname = "buildbot-pkg";
> -  version = "2.8.0";
> +  version = "2.8.1";

Wouldn't it make sense to pin this to `buildbot.version`?
