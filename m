From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Tue, 16 Aug 2022 09:51:13 +0000
Message-ID: <185838.rc946564701@nixpkgs.nixlore.dev>
In-Reply-To: <185838.patch.dd9fe977708d@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev> <185838.patch.dd9fe977708d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#discussion_r946564701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1181,6 +1181,8 @@ in {
>  
>    backports_abc = callPackage ../development/python-modules/backports_abc { };
>  
> +  backports_cached-property = callPackage ../development/python-modules/backports_cached-property { };

```suggestion
  backports-cached-property = callPackage ../development/python-modules/backports-cached-property { };
```
