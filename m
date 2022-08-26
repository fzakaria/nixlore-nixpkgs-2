From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclint: init at 0.3.4
Date: Fri, 26 Aug 2022 06:29:40 +0000
Message-ID: <188300.rc955700914@nixpkgs.nixlore.dev>
In-Reply-To: <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
References: <188300@nixpkgs.nixlore.dev> <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188300#discussion_r955700914
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32280,6 +32280,8 @@ with pkgs;
>  
>    eclair = callPackage ../applications/blockchains/eclair { };
>  
> +  eclint = callPackage ../development/tools/eclint { };

all-packages is a bit of a mess be this shouldn't be added in the blockchain section, could go above `editorconfig-checker` instead.
