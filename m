From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob: init at 0.5.3
Date: Tue, 06 Sep 2022 08:50:47 +0000
Message-ID: <189968.rc963437818@nixpkgs.nixlore.dev>
In-Reply-To: <189968.patch.3a8d85fef170@nixpkgs.nixlore.dev>
References: <189968@nixpkgs.nixlore.dev> <189968.patch.3a8d85fef170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189968#discussion_r963437818
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = ["-s" "-w" "-X main.Version=${version}"];
> +
> +  vendorHash = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
> +
> +  excludedPackages = ["example/server-db" "test/e2e" "tui-example"];

```suggestion
  excludedPackages = [ "example/server-db" "test/e2e" "tui-example" ];
```
