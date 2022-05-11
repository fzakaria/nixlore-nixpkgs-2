From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Wed, 11 May 2022 15:50:25 +0000
Message-ID: <172568.rc870486264@nixpkgs.nixlore.dev>
In-Reply-To: <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev> <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#discussion_r870486264
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/commit/default.nix b/pkgs/applications/editors/commit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    meson
> +    ninja
> +    pkg-config
> +    python3

Seems like there is no python3 stuff on upstream repo so we can drop this.

```suggestion
```
