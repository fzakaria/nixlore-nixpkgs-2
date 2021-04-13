From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CHOWTapeModel: init at unstable-2020-12-12
Date: Tue, 13 Apr 2021 16:58:27 +0000
Message-ID: <106746.rc612623523@nixpkgs.nixlore.dev>
In-Reply-To: <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
References: <106746@nixpkgs.nixlore.dev> <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106746#discussion_r612623523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20636,6 +20636,8 @@ in
>  
>    bookworm = callPackage ../applications/office/bookworm { };
>  
> +  CHOWTapeModel = callPackage ../applications/audio/CHOWTapeModel {};

```suggestion
  CHOWTapeModel = callPackage ../applications/audio/CHOWTapeModel { };
```
