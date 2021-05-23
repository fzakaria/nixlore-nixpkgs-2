From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maubot: init at 0.1.1
Date: Sun, 23 May 2021 00:39:25 +0000
Message-ID: <123760.rc637467738@nixpkgs.nixlore.dev>
In-Reply-To: <123760.rc637458561@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev> <123760.rc637458561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760#discussion_r637467738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5271,6 +5271,8 @@ in {
>  
>    prompt_toolkit = callPackage ../development/python-modules/prompt_toolkit { };
>  
> +  prompt_toolkit1 = callPackage ../development/python-modules/prompt_toolkit/1.nix { };

If it's not critical to add now, I would probably just make an issue (if one doesn't already exists) to ask upstream to support the latest version.

(This is probably just me being bitter, but) If they didn't want to deal with constant dependency churn, upstream shouldn't have written an application in python :)
