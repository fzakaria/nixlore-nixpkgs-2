From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmpmail: init at master
Date: Fri, 16 Apr 2021 22:36:18 +0000
Message-ID: <119653.rc615153272@nixpkgs.nixlore.dev>
In-Reply-To: <119653.patch.932a4ce6be42@nixpkgs.nixlore.dev>
References: <119653@nixpkgs.nixlore.dev> <119653.patch.932a4ce6be42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119653#discussion_r615153272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8779,6 +8779,8 @@ in
>  
>    tmpwatch = callPackage ../tools/misc/tmpwatch  { };
>  
> +  tmpmail = callPackage ../applications/networking/tmpmail {  };

```suggestion
  tmpmail = callPackage ../applications/networking/tmpmail { };
```
