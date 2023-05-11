From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Thu, 11 May 2023 19:55:33 +0000
Message-ID: <215158.rc1191628353@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1187783534@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1187783534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1191628353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15867,6 +15867,8 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> +  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };

I suppose it doesn't matter if we alias `squeak` into this attrset.
