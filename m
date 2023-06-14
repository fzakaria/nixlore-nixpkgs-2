From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.0.8 -> 8.3.3
Date: Wed, 14 Jun 2023 12:36:20 +0000
Message-ID: <237663.rc1229543900@nixpkgs.nixlore.dev>
In-Reply-To: <237663.patch.1c30b4b8287c@nixpkgs.nixlore.dev>
References: <237663@nixpkgs.nixlore.dev> <237663.patch.1c30b4b8287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237663#discussion_r1229543900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    makeWrapper ${electron_21}/bin/electron $out/bin/${pname} \
> +    makeWrapper ${electron_24}/bin/electron $out/bin/${pname} \

```suggestion
    makeWrapper ${electron_24}/bin/electron $out/bin/todoist-electron \
```
