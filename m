From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 17:36:40 +0000
Message-ID: <255086.rc1326314663@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325920356@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1326314663
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -475,6 +475,47 @@ rec {
>            else res;
>      };
>  
> +    # This type is like `package` but it gets merged based on the
> +    # `meta.priority` attribute.
> +    packageByPrio =

So do I understand correctly that we are OK with the changes as proposed in this PR currently, or do we need any changes still?
