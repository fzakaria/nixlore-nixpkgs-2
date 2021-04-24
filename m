From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lefthook: 0.7.2 -> 0.7.3
Date: Sat, 24 Apr 2021 01:13:01 +0000
Message-ID: <120346.rc619559231@nixpkgs.nixlore.dev>
In-Reply-To: <120346.patch.53796929e315@nixpkgs.nixlore.dev>
References: <120346@nixpkgs.nixlore.dev> <120346.patch.53796929e315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120346#discussion_r619559231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5950,9 +5950,6 @@ in
>    lbreakout2 = callPackage ../games/lbreakout2 { };
>  
>    lefthook = callPackage ../applications/version-management/git-and-tools/lefthook {

```suggestion
  lefthook = callPackage ../applications/version-management/git-and-tools/lefthook { };
```
