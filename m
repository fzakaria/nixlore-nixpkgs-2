From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sun, 27 Sep 2020 00:59:15 +0000
Message-ID: <98734.rc495511812@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495511812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
> @@ -1,24 +1,28 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "sametmax";
>      repo = "0bin";
> -    rev = "7da1615";
> -    sha256 = "1pzcwy454kn5216pvwjqzz311s6jbh7viw9s6kw4xps6f5h44bid";
> +    rev = "v1.0.5";
> +    sha256 = "sha256-JvgPWkycHJApHZJcvf3Oxm0fq625jr0FJ5/6IRAc3rU";

please change to base32
