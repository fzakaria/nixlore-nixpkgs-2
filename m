From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 11:49:09 +0000
Message-ID: <119132.rc620221840@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611532535@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611532535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620221840
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

I'd like to avoid fixed output derivations if possible. The Yarn2Nix tool is also the common way in nixpkgs to package yarn software, it knows much better than me how to compile / install, and will receive care from other maintainers if something arises.
