From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 23 Aug 2020 18:51:13 +0000
Message-ID: <94858.rc475252370@nixpkgs.nixlore.dev>
In-Reply-To: <94858.rc471048300@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.rc471048300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r475252370
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -205,96 +205,105 @@ let
>      };
>  
>      testSubs = ''

I am generally also in favor of starting with a 1:1 translation generally. but @aszlig's suggestion is too good to not do it right now.
