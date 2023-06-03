From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 03 Jun 2023 16:11:57 +0000
Message-ID: <230380.rc1215630369@nixpkgs.nixlore.dev>
In-Reply-To: <230380.r1459715319@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.r1459715319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1215630369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/zwave-js-server/default.nix b/pkgs/servers/home-automation/zwave-js-server/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) zwave-js;
> +    };
> +  };
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/zwave-js/zwave-js-server/releases/tag/${version}";
```
