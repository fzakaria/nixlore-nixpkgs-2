From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add trunk-ng, a fork of trunk
Date: Wed, 11 Oct 2023 17:52:02 +0000
Message-ID: <258616.rc1355480569@nixpkgs.nixlore.dev>
In-Reply-To: <258616.patch.32814b01a40c@nixpkgs.nixlore.dev>
References: <258616@nixpkgs.nixlore.dev> <258616.patch.32814b01a40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258616#discussion_r1355480569
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14063,6 +14063,10 @@ with pkgs;
>  
>    trunk-io = callPackage ../development/tools/trunk-io { };
>  
> +  trunk-ng = callPackage ../development/tools/trunk-ng {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
> +  };

Try moving it to the new `by-name` hierarchy, see https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name
