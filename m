From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: 1.4.00.26453 -> 1.5.00.10453
Date: Mon, 02 May 2022 07:10:12 +0000
Message-ID: <170863.rc862631500@nixpkgs.nixlore.dev>
In-Reply-To: <170863.patch.1ce8edff505a@nixpkgs.nixlore.dev>
References: <170863@nixpkgs.nixlore.dev> <170863.patch.1ce8edff505a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170863#discussion_r862631500
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -37,7 +37,7 @@ let
>  
>      src = fetchurl {
>        url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
> -      sha256 = "0ndqk893l17m42hf5fiiv6mka0v7v8r54kblvb67jsxajdvva5gf";
> +      sha256 = "sha256-fLVw2axSMetuaoRzjg+x4DRYY8WP5TQbL7LbfF6LFfA=";

```suggestion
      hash = "sha256-fLVw2axSMetuaoRzjg+x4DRYY8WP5TQbL7LbfF6LFfA=";
```
