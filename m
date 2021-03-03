From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [needs new maintainer] gitRepo: Remove myself as maintainer
Date: Wed, 03 Mar 2021 12:24:09 +0000
Message-ID: <114835.rc586373270@nixpkgs.nixlore.dev>
In-Reply-To: <114835.patch.e7e490113371@nixpkgs.nixlore.dev>
References: <114835@nixpkgs.nixlore.dev> <114835.patch.e7e490113371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114835#discussion_r586373270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
> @@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://android.googlesource.com/tools/repo";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.primeos ];
>      platforms = platforms.unix;

```suggestion
    maintainers = [ ];
    platforms = platforms.unix;
```
