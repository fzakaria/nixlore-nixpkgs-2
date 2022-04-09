From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru-theme: 22.04.3.1 -> unstable-2022-04-07
Date: Sat, 09 Apr 2022 12:07:11 +0000
Message-ID: <167693.rc846623778@nixpkgs.nixlore.dev>
In-Reply-To: <167693.patch.510dfffd7567@nixpkgs.nixlore.dev>
References: <167693@nixpkgs.nixlore.dev> <167693.patch.510dfffd7567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167693#discussion_r846623778
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/yaru/default.nix b/pkgs/data/themes/yaru/default.nix
> @@ -16,21 +16,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "yaru";
> -  version = "22.04.3.1";
> +  version = "unstable-04-07-2022"; # 22.04.3.1 is broken

```suggestion
  version = "unstable-2022-07-04"; # 22.04.3.1 is broken
```
