From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.okta: 2.9.2 -> 2.9.3
Date: Tue, 29 Aug 2023 22:19:12 +0000
Message-ID: <251803.rc1309406762@nixpkgs.nixlore.dev>
In-Reply-To: <251803.rc1308288474@nixpkgs.nixlore.dev>
References: <251803@nixpkgs.nixlore.dev> <251803.rc1308288474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251803#discussion_r1309406762
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
> @@ -20,20 +20,30 @@
>  , yarl
>  }:
>  
> +let
> +  aenum_fixed = aenum.overridePythonAttrs (oldAttrs: rec {

I took the initiative to make a PR that would fix their package https://github.com/okta/okta-sdk-python/pull/370
