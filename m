From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.29.7 -> 15.35.7
Date: Tue, 22 Nov 2022 13:19:57 +0000
Message-ID: <202323.rc1029318035@nixpkgs.nixlore.dev>
In-Reply-To: <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
References: <202323@nixpkgs.nixlore.dev> <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202323#discussion_r1029318035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -79,9 +114,10 @@ mkDerivation rec {
>  
>    makeWrapperArgs = [
>      "--prefix PATH : ${lib.makeBinPath [ getconf coreutils ]}"
> -    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXrandr libX11 libXext libXdamage libXtst libSM libXfixes dbus ]}"
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXrandr libX11 libXext libXdamage libXtst libSM libXfixes dbus icu63]}"

```suggestion
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXrandr libX11 libXext libXdamage libXtst libSM libXfixes dbus icu63 ]}"
```
