From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 25 Jul 2022 13:41:38 +0000
Message-ID: <181963.rc928899214@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928899214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, git
> +, bashInteractive
> +, glibcLocales
> +, runtimeShell
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  name = "ble.sh";

```suggestion
  name = "blesh";
```
