From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 22:44:10 +0000
Message-ID: <158534.rc803152153@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc803140360@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc803140360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r803152153
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -148,6 +148,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>  
>    lsusb = callPackage ../os-specific/darwin/lsusb { };
>  
> +  MoltenVK = callPackage ../os-specific/darwin/MoltenVK { };

Wasn’t sure whether to follow the style of other frameworks or everything else. I’ve made the change. Thanks for the feedback!
