From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Tue, 18 Apr 2023 01:34:50 +0000
Message-ID: <226522.rc1169402618@nixpkgs.nixlore.dev>
In-Reply-To: <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1169402618
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, pango
> +, udev
> +, xdg-utils
> +, xorg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Publii";

i think we prefer lowercase package names?

```suggestion
  pname = "publii";
```
