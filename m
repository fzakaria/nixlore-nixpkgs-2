From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 20:19:09 +0000
Message-ID: <155252.rc785489695@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487591@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785489695
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ethercalc/default.nix b/pkgs/servers/web-apps/ethercalc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  ethercalc = lib.head (lib.attrValues nodePackages);
> +
> +  combined = ethercalc.override {
> +    meta = with lib; {
> +      description = "Online collaborative spreadsheet";
> +      license = licenses.free;

if multiple licenses apply you can also put a list here with all of them instead of just a single license.
