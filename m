From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: unstable-2021-04-15 -> 2.2.1
Date: Tue, 21 Sep 2021 03:58:55 +0000
Message-ID: <138750.rc712677807@nixpkgs.nixlore.dev>
In-Reply-To: <138750.patch.0c5c9f42f7f3@nixpkgs.nixlore.dev>
References: <138750@nixpkgs.nixlore.dev> <138750.patch.0c5c9f42f7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138750#discussion_r712677807
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4168,6 +4168,8 @@ with pkgs;
>  
>    cwebbin = callPackage ../development/tools/misc/cwebbin { };
>  
> +  cve-bin-tool = callPackage ../tools/security/cve-bin-tool { };

```suggestion
  cve-bin-tool = with python3Packages; callPackage ../tools/security/cve-bin-tool { };
```
