From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Fri, 22 Jan 2021 10:30:09 +0000
Message-ID: <107405.rc562537525@nixpkgs.nixlore.dev>
In-Reply-To: <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev> <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#discussion_r562537525
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -0,0 +1,230 @@
> [...]
> +
> +assert cupsSupport -> cups != null;
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "gtk4";
> +  version = "4.0.0";

```suggestion
  version = "4.0.2";
```
