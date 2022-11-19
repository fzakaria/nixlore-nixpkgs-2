From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sat, 19 Nov 2022 07:48:04 +0000
Message-ID: <193682.rc1027051669@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975283@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1027051669
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, dotnetCorePackages
> +, marksman
> +, testVersion
> +}:
> +
> +buildDotnetModule rec {
> +  pname = "marksman";
> +  version = "2022-10-30";

OK. Even if I don't like it, since no one is answering, I've added `unstable-` prefix. I hope it can be merged now.
