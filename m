From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_zen: 5.8.13 -> 5.9.3
Date: Fri, 16 Oct 2020 22:16:46 +0000
Message-ID: <100645.rc506744345@nixpkgs.nixlore.dev>
In-Reply-To: <100645.rc506725922@nixpkgs.nixlore.dev>
References: <100645@nixpkgs.nixlore.dev> <100645.rc506725922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100645#discussion_r506744345
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub, buildLinux, ... } @ args:
>  
>  let
> -  version = "5.8.13";
> +  version = "5.9.0";

I can separate them into different variables I guess. I had set it to `5.9` initially until I found this.
