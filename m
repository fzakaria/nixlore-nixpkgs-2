From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 19:14:04 +0000
Message-ID: <172366.rc869598505@nixpkgs.nixlore.dev>
In-Reply-To: <172366.rc869582298@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.rc869582298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869598505
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -72,6 +72,12 @@ with pkgs;
>    dhall = callPackage ./dhall { };
>  
>    makeWrapper = callPackage ./make-wrapper {};

I don't know, I prefer `{}`, the file is mostly full of `{}` and I don't think we have an explicit convention for this anywhere :/
