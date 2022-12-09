From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 4.4.2 -> 4.4.3
Date: Fri, 09 Dec 2022 09:38:02 +0000
Message-ID: <205202.rc1044260551@nixpkgs.nixlore.dev>
In-Reply-To: <205202.patch.7180c66687dd@nixpkgs.nixlore.dev>
References: <205202@nixpkgs.nixlore.dev> <205202.patch.7180c66687dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205202#discussion_r1044260551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -1,15 +1,8 @@
>  { callPackage, fetchpatch, ... }@args:

```suggestion
{ callPackage, ... }@args:
```
