From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Watir2
Date: Sun, 21 Mar 2021 20:08:17 +0000
Message-ID: <115501.rc598330626@nixpkgs.nixlore.dev>
In-Reply-To: <115501.patch.5ad508c2048c@nixpkgs.nixlore.dev>
References: <115501@nixpkgs.nixlore.dev> <115501.patch.5ad508c2048c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115501#discussion_r598330626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25135,6 +25135,7 @@ in
>    viber = callPackage ../applications/networking/instant-messengers/viber { };
>  
>    wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
> +  watir = callPackage ../applications/misc/watir { };

```suggestion
  wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };

  watir = callPackage ../applications/misc/watir { };
```
