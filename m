From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 15 Apr 2021 02:46:27 +0000
Message-ID: <113244.rc613719708@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc605522597@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc605522597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r613719708
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
> @@ -1,20 +1,31 @@
> [...]
> +, srht
> +, pygit2
> +, scmsrht
> +}:
>  let
> -  version = "0.61.10";
> +  version = "0.72.8";
> +  src = fetchgit {

this one still needs submodules.
