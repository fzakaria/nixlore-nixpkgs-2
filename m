From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kwallet pam fix
Date: Sat, 07 Nov 2020 15:41:49 +0000
Message-ID: <103080.rc519189657@nixpkgs.nixlore.dev>
In-Reply-To: <103080.patch.34ee4458ab7e@nixpkgs.nixlore.dev>
References: <103080@nixpkgs.nixlore.dev> <103080.patch.34ee4458ab7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103080#discussion_r519189657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -25,6 +25,10 @@ in mkDerivation {
>      # Fix missing include for gettimeofday()
>      ''
>        sed -e '1i#include <sys/time.h>' -i src/helper/HelperApp.cpp
> +    '' +
> +    # Fix pam rule for autologin https://github.com/sddm/sddm/issues/1265
> +    ''

```suggestion
    # Fix pam rule for autologin https://github.com/sddm/sddm/issues/1265
```
