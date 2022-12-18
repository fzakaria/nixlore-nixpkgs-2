From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sun, 18 Dec 2022 16:29:32 +0000
Message-ID: <206580.rc1051629461@nixpkgs.nixlore.dev>
In-Reply-To: <206580.patch.889395b1588c@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.patch.889395b1588c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051629461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -169,6 +169,7 @@ stdenv.mkDerivation rec {
>  
>    # Wrap manually
>    dontWrapQtApps = true;

```suggestion
```
