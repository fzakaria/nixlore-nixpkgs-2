From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:18:28 +0000
Message-ID: <146515.rc754676693@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754676693
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aqbanking/gwenhywfar.nix b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
> @@ -7,6 +7,7 @@
>  , pluginSearchPaths ? [
>      "/run/current-system/sw/lib/gwenhywfar/plugins"
>      ".nix-profile/lib/gwenhywfar/plugins"
> +    "$XDG_DATA_HOME/nix/profile/lib/gwenhywfar/plugins"

```suggestion
    "$XDG_STATE_HOME/nix/profile/lib/gwenhywfar/plugins"
```
