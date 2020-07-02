From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-jsonnet: add jsonnetfmt binary
Date: Thu, 02 Jul 2020 04:40:22 +0000
Message-ID: <91953.rc448744571@nixpkgs.nixlore.dev>
In-Reply-To: <91953.patch.cbd51be0c821@nixpkgs.nixlore.dev>
References: <91953@nixpkgs.nixlore.dev> <91953.patch.cbd51be0c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91953#discussion_r448744571
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go-jsonnet/default.nix b/pkgs/development/compilers/go-jsonnet/default.nix
> @@ -13,12 +13,12 @@ buildGoModule rec {
>  
>    vendorSha256 = "0nsm4gsbbn8myz4yfi6m7qc3iizhdambsr18iks0clkdn3mi2jn1";
>  
> -  subPackages = [ "cmd/jsonnet" ];
> +  subPackages = [ "cmd/jsonnet", "cmd/jsonnetfmt" ];

list items are separated by space, not comma https://nixos.org/nix/manual/#idm140737322008768
```suggestion
  subPackages = [ "cmd/jsonnet" "cmd/jsonnetfmt" ];
```
besides that, LGTM
