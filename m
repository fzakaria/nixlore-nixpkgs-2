From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nimdow: init at 0.7.36
Date: Sun, 12 Mar 2023 13:40:06 +0000
Message-ID: <220706.rc1133257673@nixpkgs.nixlore.dev>
In-Reply-To: <220706.patch.e1da025e9f9f@nixpkgs.nixlore.dev>
References: <220706@nixpkgs.nixlore.dev> <220706.patch.e1da025e9f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220706#discussion_r1133257673
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
> @@ -2,7 +2,8 @@
>  
>  lib.makeScope newScope (self:
>    let callPackage = self.callPackage;
> -  in {
> +  in
> +  {

Some unintentional reformatting maybe
