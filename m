From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Fri, 04 Jun 2021 11:43:37 +0000
Message-ID: <125445.rc645506080@nixpkgs.nixlore.dev>
In-Reply-To: <125445.rc645395035@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev> <125445.rc645395035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#discussion_r645506080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6226,8 +6234,6 @@ in {
>  
>    pyro-ppl = callPackage ../development/python-modules/pyro-ppl { };
>  
> -  pyroon = callPackage ../development/python-modules/pyroon { };

I disagree. It was introduced on 2021-05-28 into master and home-assistant is its only consumer within nixpkgs. I think it is fair to say we can deprecate the wrong name with impunity.
