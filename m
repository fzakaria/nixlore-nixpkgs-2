From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Thu, 16 Feb 2023 20:11:45 +0000
Message-ID: <215693.rc1108977364@nixpkgs.nixlore.dev>
In-Reply-To: <215693.patch.d8747030598e@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.patch.d8747030598e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1108977364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix b/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix
> @@ -0,0 +1,322 @@
> +{
> +  "abstract_ring" = {

If we are downloading so many files, why not download the entire repo and unpack the archives in it?
