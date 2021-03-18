From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: init at 0.0.13
Date: Thu, 18 Mar 2021 14:10:59 +0000
Message-ID: <116745.rc596907823@nixpkgs.nixlore.dev>
In-Reply-To: <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
References: <116745@nixpkgs.nixlore.dev> <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116745#discussion_r596907823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -816,6 +816,8 @@ in
>      flavour = "git";
>    };
>  
> +  logseq = callPackage ../applications/misc/logseq { };

```suggestion
  logseq = callPackage ../applications/misc/logseq {
  	electron = electron_11;
  };
```
