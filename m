From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 12 Nov 2021 16:20:39 +0000
Message-ID: <135881.rc748417418@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc744597267@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc744597267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748417418
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -96,7 +98,7 @@ for arg; do
>          case $argfun in
>              set_*)
>                  var=${argfun#set_}
> -                eval $var=$arg
> +                eval $var="\"$arg\""

Done
