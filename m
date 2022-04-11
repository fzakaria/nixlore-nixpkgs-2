From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Mon, 11 Apr 2022 22:18:41 +0000
Message-ID: <166879.rc847783773@nixpkgs.nixlore.dev>
In-Reply-To: <166879.r938633563@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.r938633563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r847783773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -68,6 +68,28 @@ rec {
>        useAndroidPrebuilt = false;
>        useiOSPrebuilt = false;
>  
> +      needsLibtoolUsrBinFileFix = isCross: with final;

Suggestion: How about we always fix this to not needing to keep track of this and in projects? Because I don't think that anytime soon this is fixed *everywhere*.
