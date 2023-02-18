From: "slwst" <slwst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Sat, 18 Feb 2023 17:41:45 +0000
Message-ID: <215693.rc1111065038@nixpkgs.nixlore.dev>
In-Reply-To: <215693.rc1108977364@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.rc1108977364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1111065038
X-GitHub-Login: slwst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix b/pkgs/data/themes/adi1090x-plymouth-themes/shas.nix
> @@ -0,0 +1,322 @@
> +{
> +  "abstract_ring" = {

Ahh great find.  Modified `update.sh` to retrieve the last master ref and make all calls using the ref-specific endpoints.  This should  guarantee that `shas.nix` will always be accurate regardless if upstream has been updated and the package has not.
