From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Fri, 17 Feb 2023 23:25:22 +0000
Message-ID: <215693.rc1110443141@nixpkgs.nixlore.dev>
In-Reply-To: <215693.rc1108977364@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.rc1108977364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1110443141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix b/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix
> @@ -0,0 +1,322 @@
> +{
> +  "abstract_ring" = {

Oh, right. I was assuming we could just download the correct theme on demand but that wouldn't cache well. 

I just noticed another thing: all the archives are downloaded from master, so the hashes will be invalid if one gets updated.
