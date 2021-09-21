From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: unstable-2021-04-15 -> 2.2.1
Date: Tue, 21 Sep 2021 19:05:42 +0000
Message-ID: <138750.rc713339877@nixpkgs.nixlore.dev>
In-Reply-To: <138750.rc712677807@nixpkgs.nixlore.dev>
References: <138750@nixpkgs.nixlore.dev> <138750.rc712677807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138750#discussion_r713339877
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4168,6 +4168,8 @@ with pkgs;
>  
>    cwebbin = callPackage ../development/tools/misc/cwebbin { };
>  
> +  cve-bin-tool = callPackage ../tools/security/cve-bin-tool { };

No need to use `with`.

```suggestion
  cve-bin-tool = python3Packages.callPackage ../tools/security/cve-bin-tool { };
```
