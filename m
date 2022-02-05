From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh2md: init at 2.0.0
Date: Sat, 05 Feb 2022 02:15:33 +0000
Message-ID: <158152.rc799926365@nixpkgs.nixlore.dev>
In-Reply-To: <158152.patch.8b619ce24d9b@nixpkgs.nixlore.dev>
References: <158152@nixpkgs.nixlore.dev> <158152.patch.8b619ce24d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158152#discussion_r799926365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3169,6 +3169,8 @@ with pkgs;
>  
>    ghidra-bin = callPackage ../tools/security/ghidra { };
>  
> +  gh2md = python3Packages.callPackage ../tools/backup/gh2md { };

```suggestion
  gh2md = callPackage ../tools/backup/gh2md { };
```

using callPackage from sub-package sets is discouraged
