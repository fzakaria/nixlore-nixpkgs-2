From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 15:43:20 +0000
Message-ID: <92339.rc449890957@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449886495@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449886495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449890957
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3442,6 +3442,8 @@ in
>  
>    feedreader = callPackage ../applications/networking/feedreaders/feedreader {};
>  
> +  feeds = callPackage ../applications/networking/feedreaders/feeds {};

I've used it before without needing to qualify normal packages: 
- https://github.com/NixOS/nixpkgs/blob/93ebfdad49e8985792c0d1af43ff1be6c87c9a9e/pkgs/development/tools/cmake-language-server/default.nix#L3
- https://github.com/NixOS/nixpkgs/blob/a408cd9e7ca97fed8fd2acd73d3082806bb73397/pkgs/development/python-modules/debugpy/default.nix#L2
