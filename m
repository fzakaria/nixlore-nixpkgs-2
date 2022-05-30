From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.unstable: pre20220512 -> pre20220530
Date: Mon, 30 May 2022 19:07:26 +0000
Message-ID: <175492.rc885039979@nixpkgs.nixlore.dev>
In-Reply-To: <175492.patch.963e1c79dcd3@nixpkgs.nixlore.dev>
References: <175492@nixpkgs.nixlore.dev> <175492.patch.963e1c79dcd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175492#discussion_r885039979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -87,14 +87,15 @@ in lib.makeExtensible (self: {
>  
>    stable = self.nix_2_8;
>  
> +  # remember to backport updates to the stable branch!

22.05 right now is a special occasion but I don't think this should be general true cause updates can have breaking changes and be buggy.
