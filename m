From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: fix version, only build the main package
Date: Tue, 18 Apr 2023 18:43:17 +0000
Message-ID: <226894.rc1170441697@nixpkgs.nixlore.dev>
In-Reply-To: <226894.patch.31efcd6c104f@nixpkgs.nixlore.dev>
References: <226894@nixpkgs.nixlore.dev> <226894.patch.31efcd6c104f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226894#discussion_r1170441697
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-BE/UnJw5elHYmyB+quN89ZkrlMcTjaVN0T2+h8cpPS8=";
>  
> +  subPackages = [ "." ];
> +

Can you build all package and move them to separate output ? Or their are not useful ?
