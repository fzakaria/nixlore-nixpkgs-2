From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dissallow underscore in python pkg attribute
Date: Tue, 25 Oct 2022 09:35:22 +0000
Message-ID: <197228.rc1004240473@nixpkgs.nixlore.dev>
In-Reply-To: <197228.patch.19d0f2610df3@nixpkgs.nixlore.dev>
References: <197228@nixpkgs.nixlore.dev> <197228.patch.19d0f2610df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197228#discussion_r1004240473
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -13,6 +13,12 @@
>  
>  (let
>  
> +  checkPythonPkgsAttrNames = self: super:

Good to have this check!
(just putting this comment here so it is easier to find this function when reviewing)
