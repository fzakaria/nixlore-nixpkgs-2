From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak mailctl
Date: Sat, 02 Sep 2023 22:26:31 +0000
Message-ID: <252899.rc1314013617@nixpkgs.nixlore.dev>
In-Reply-To: <252899.rc1313823603@nixpkgs.nixlore.dev>
References: <252899@nixpkgs.nixlore.dev> <252899.rc1313823603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252899#discussion_r1314013617
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -314,6 +314,8 @@ self: super: {
>    # defined as >= 3.1  && < 3.2, can be removed once pandoc gets bumped by Stackage.
>    patat = super.patat.override { pandoc = self.pandoc_3_1_6; };
> 
> +  twain = super.twain.override { http2 = self.http2_3_0_3; };

Done.
