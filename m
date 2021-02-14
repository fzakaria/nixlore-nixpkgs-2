From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwanalyzer: init at 1.4.3
Date: Sun, 14 Feb 2021 23:40:59 +0000
Message-ID: <109842.rc575883645@nixpkgs.nixlore.dev>
In-Reply-To: <109842.patch.cb127b053177@nixpkgs.nixlore.dev>
References: <109842@nixpkgs.nixlore.dev> <109842.patch.cb127b053177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109842#discussion_r575883645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fwanalyzer/default.nix b/pkgs/tools/filesystems/fwanalyzer/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> + # propagatedBuildInputs = [
> +  #  e2tools
> +  #  mtools
> + # ];

```suggestion
```
