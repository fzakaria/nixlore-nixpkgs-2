From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.history-service: init at 0.4
Date: Sun, 17 Dec 2023 18:11:35 +0000
Message-ID: <261031.rc1429228679@nixpkgs.nixlore.dev>
In-Reply-To: <261031.patch.d7193bd0f82e@nixpkgs.nixlore.dev>
References: <261031@nixpkgs.nixlore.dev> <261031.patch.d7193bd0f82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261031#discussion_r1429228679
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/history-service/default.nix b/pkgs/desktops/lomiri/services/history-service/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +  patches = [
> +    # Deprecation warnings with Qt5.15, allow disabling -Werror
> +    # Remove when version > 0.4
> +    (fetchpatch {
> +      url = "https://gitlab.com/ubports/development/core/history-service/-/commit/1370777952c6a2efb85f582ff8ba085c2c0e290a.patch";
> +      hash = "sha256-Z/dFrFo7WoPZlKto6wNGeWdopsi8iBjmd5ycbqMKgxo=";
> +    })
> +    ./0001-Drop-deprecated-qt5_use_modules.patch

Can this be upstreamed and fetched?
