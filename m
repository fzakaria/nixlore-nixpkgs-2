From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-framework: init at 0.72.9
Date: Wed, 21 Jun 2023 17:13:05 +0000
Message-ID: <238469.rc1237334246@nixpkgs.nixlore.dev>
In-Reply-To: <238469.patch.62f5b9eeec65@nixpkgs.nixlore.dev>
References: <238469@nixpkgs.nixlore.dev> <238469.patch.62f5b9eeec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238469#discussion_r1237334246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gr-framework/default.nix b/pkgs/development/libraries/gr-framework/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GR framework: a graphics library for visualisation applications";
> +    homepage = "https://gr-framework.org";
> +    maintainers = [ lib.maintainers.paveloom ];
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
