From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scrapy: 2.1.0 -> 2.2.0
Date: Mon, 20 Jul 2020 01:23:28 +0000
Message-ID: <92389.rc456983568@nixpkgs.nixlore.dev>
In-Reply-To: <92389.rc449980251@nixpkgs.nixlore.dev>
References: <92389@nixpkgs.nixlore.dev> <92389.rc449980251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92389#discussion_r456983568
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -55,6 +56,7 @@ buildPythonPackage rec {
>      w3lib
>      zope_interface
>      protego
> +    itemadapter
>    ];
>  
>    patches = [

Sorry about that, I meant to open this PR as draft.
With [Scrapy 2.2.1](https://github.com/scrapy/scrapy/releases/tag/2.2.1), this patch is no longer necessary:
>The `startproject` command no longer makes unintended changes to the permissions of files in the destination folder, such as removing execution permissions
