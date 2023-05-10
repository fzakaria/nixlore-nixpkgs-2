From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Wed, 10 May 2023 13:17:53 +0000
Message-ID: <229030.rc1189898812@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1189898812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -1,8 +1,23 @@
> [...]
> +    mdDoc
> +    mergeOneOption
> +    mkDefault
> +    mkOption
> +    mkOptionType
> +    optionalString
> +    types
> +  ;

I agree with most other changes but adding those long lists which need to maintained is IMO not an improvement and much more the opposite. I will always prefer writing lib in front of a function over maintaining this list. I would suggest to leave this file as it is to unblock all other changes where the improvement is clearly visible and not as discutable IMO.
