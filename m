From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 10:19:41 +0000
Message-ID: <120802.rc621073045@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.f223a67c651a@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.f223a67c651a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r621073045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -1,43 +1,87 @@
> [...]
>    NIX_LDFLAGS = "-lxcb-shm";
>  
> -  propagatedBuildInputs = [zlib];
> -
>    enableParallelBuilding = true;
>  
>    meta = with lib; {
>      homepage = "http://www.xine-project.org/";

```suggestion
    homepage = "https://sourceforge.net/projects/xine/";
```
