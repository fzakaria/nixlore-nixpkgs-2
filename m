From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bismuth: init at 2.1.0
Date: Tue, 09 Nov 2021 14:15:46 +0000
Message-ID: <145196.rc745656710@nixpkgs.nixlore.dev>
In-Reply-To: <145196.patch.ed256b9c89cd@nixpkgs.nixlore.dev>
References: <145196@nixpkgs.nixlore.dev> <145196.patch.ed256b9c89cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145196#discussion_r745656710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/bismuth/default.nix b/pkgs/desktops/plasma-5/3rdparty/addons/bismuth/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pname = "bismuth";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Bismuth-Forge";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "4lV/JsPYU0cYb42NwcPQcSzSzafBuXYbmcKQIEQAaVo=";

```suggestion
    sha256 = "sha256-4lV/JsPYU0cYb42NwcPQcSzSzafBuXYbmcKQIEQAaVo=";
```
