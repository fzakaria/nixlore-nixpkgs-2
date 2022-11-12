From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sat, 12 Nov 2022 20:04:54 +0000
Message-ID: <193682.rc1020800521@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1018275932@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1018275932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1020800521
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, fetchFromGitHub
> +, buildDotnetModule
> +, dotnetCorePackages
> +}:
> +
> +buildDotnetModule rec {

> but I don't know if `buildDotnetModule` supports that yet.

I don't think it does.
