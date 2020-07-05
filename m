From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 14:53:39 +0000
Message-ID: <92339.rc449886495@nixpkgs.nixlore.dev>
In-Reply-To: <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449886495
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

I've seen other packages use `python3Packages.callPackage` so python packages are passed as arguments to the expression. I prefer it over accessing them through `python3.pkgs` / `python3Packages`, but I'm not sure if it's the generally accepted approach.
