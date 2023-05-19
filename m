From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Fri, 19 May 2023 00:31:23 +0000
Message-ID: <216466.rc1198417894@nixpkgs.nixlore.dev>
In-Reply-To: <216466.patch.137b97e2f619@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev> <216466.patch.137b97e2f619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#discussion_r1198417894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -25,6 +32,19 @@ buildGoModule rec {
>  
>    nativeCheckInputs = [ git ];
>  
> +  # - On macOS, an executable must be signed with the right entitlement(s) to be
> +  #   able to use the Virtualization framework at runtime.

Duplicated comment with above
