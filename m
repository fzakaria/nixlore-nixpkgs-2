From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faraday: init at 0.2.3
Date: Mon, 10 May 2021 22:36:48 +0000
Message-ID: <122477.rc629726599@nixpkgs.nixlore.dev>
In-Reply-To: <122477.patch.cbd71e1cd49e@nixpkgs.nixlore.dev>
References: <122477@nixpkgs.nixlore.dev> <122477.patch.cbd71e1cd49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122477#discussion_r629726599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27532,6 +27532,8 @@ in
>  
>    exodus = callPackage ../applications/blockchains/exodus { };
>  
> +  faraday = callPackage ../applications/blockchains/faraday.nix { };

```suggestion
  faraday = callPackage ../applications/blockchains/faraday { };
```
