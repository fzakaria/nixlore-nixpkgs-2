From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Thu, 18 Mar 2021 08:38:22 +0000
Message-ID: <114065.rc596648998@nixpkgs.nixlore.dev>
In-Reply-To: <114065.patch.69d546054a6f@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.patch.69d546054a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r596648998
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
> @@ -6,13 +6,13 @@ with lib;
>  
>  perlPackages.buildPerlPackage rec {
>    pname = "convos";
> -  version = "5.11";
> +  version = "6.00";

```suggestion
  version = "6.06";
```
