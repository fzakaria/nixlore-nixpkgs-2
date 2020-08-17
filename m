From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Mon, 17 Aug 2020 11:26:35 +0000
Message-ID: <94858.rc471414654@nixpkgs.nixlore.dev>
In-Reply-To: <94858.rc471048300@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.rc471048300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r471414654
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -205,96 +205,105 @@ let
>      };
>  
>      testSubs = ''

I felt that it would be more appropriate to keep this a simple port/translation rather than start refactoring. I can change this to use a dict, though, if you prefer?
