From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Wed, 18 Jan 2023 19:50:11 +0000
Message-ID: <210579.rc1074007450@nixpkgs.nixlore.dev>
In-Reply-To: <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev> <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#discussion_r1074007450
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoPackage rec {
> +  pname = "ddev";
> +  version = "1.21.4";
> +  goPackagePath = "github.com/drud/ddev";
> +
> +  src = fetchFromGitHub {
> +    owner = "drud";
> +    repo = "ddev";

```suggestion
    repo = pname;
```
