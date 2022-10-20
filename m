From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deldir: specify iconv library for darwin.
Date: Thu, 20 Oct 2022 21:36:31 +0000
Message-ID: <196979.rc1001141141@nixpkgs.nixlore.dev>
In-Reply-To: <196979.patch.e8327603e110@nixpkgs.nixlore.dev>
References: <196979@nixpkgs.nixlore.dev> <196979.patch.e8327603e110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196979#discussion_r1001141141
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -498,6 +498,7 @@ let
>  
>    packagesWithBuildInputs = {
>      # sort -t '=' -k 2

I don't know why this line is here it is not enforced before. @jbedo if you want to sort this list.
