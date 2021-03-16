From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 08:45:27 +0000
Message-ID: <116493.rc594963712@nixpkgs.nixlore.dev>
In-Reply-To: <116493.patch.2d9ac443208a@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.patch.2d9ac443208a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r594963712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/idna/default.nix b/pkgs/applications/video/kodi-packages/idna/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = addonUpdateScript {
> +    attrPath = "kodi.packages.idna";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Freso/script.module.idna";
> +    description = "Internationalized Domain Names for Python";

Missing maintainer.
