From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 23 Aug 2020 11:02:59 +0000
Message-ID: <94858.rc475205263@nixpkgs.nixlore.dev>
In-Reply-To: <94858.rc471048300@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.rc471048300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r475205263
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -205,96 +205,105 @@ let
>      };
>  
>      testSubs = ''

I would also make this as much of a 1:1 translation as possible for the time being.
