From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.unstable: 2.14.1 -> 2.15.0
Date: Thu, 13 Apr 2023 06:31:06 +0000
Message-ID: <225800.rc1165063089@nixpkgs.nixlore.dev>
In-Reply-To: <225800.rc1165053232@nixpkgs.nixlore.dev>
References: <225800@nixpkgs.nixlore.dev> <225800.rc1165053232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225800#discussion_r1165063089
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -61,6 +61,7 @@ let
>  
>      contentAddressedByDefault = mkMassRebuild {
>        feature = "set `__contentAddressed` to true by default";
> +      #default = true;

How did I manage to do that? Yeah, accident.
