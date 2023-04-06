From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Thu, 06 Apr 2023 03:13:46 +0000
Message-ID: <221729.rc1159241409@nixpkgs.nixlore.dev>
In-Reply-To: <221729.r1373994699@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.r1373994699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1159241409
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-blezz/default.nix b/pkgs/applications/misc/rofi-blezz/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pkg-config
> +, rofi-unwrapped
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofi-blezz";
> +  version = "unstable-2022-09-07";

```suggestion
  version = "2022-09-07";
```
