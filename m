From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Sun, 15 May 2022 14:15:57 +0000
Message-ID: <173142.rc873176297@nixpkgs.nixlore.dev>
In-Reply-To: <173142.rc873167451@nixpkgs.nixlore.dev>
References: <173142@nixpkgs.nixlore.dev> <173142.rc873167451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173142#discussion_r873176297
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -1,15 +1,39 @@
> [...]
> +
> +  owner = "zerotier";
> +  repo = "ZeroTierOne";
>  
>    src = fetchFromGitHub {
> -    owner = "zerotier";
> -    repo = "ZeroTierOne";
> +    inherit owner repo;

> Any reason to move them out?

they were used in several places at some point, but now indeed they are not
