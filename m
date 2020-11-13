From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.logging-effect: fix dependency resolution
Date: Fri, 13 Nov 2020 20:30:36 +0000
Message-ID: <98205.rc523206812@nixpkgs.nixlore.dev>
In-Reply-To: <98205.rc490877183@nixpkgs.nixlore.dev>
References: <98205@nixpkgs.nixlore.dev> <98205.rc490877183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98205#discussion_r523206812
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1360,6 +1360,10 @@ self: super: {
>      extraPrefix = "";
>    });
>  
> +  logging-effect = markUnbroken (super.logging-effect.override {
> +    unliftio-core = super.unliftio-core_0_2_0_1;
> +  });

Will there be more updates to this pull request?
