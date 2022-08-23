From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayws: init at unstable-2022-03-10
Date: Tue, 23 Aug 2022 21:00:09 +0000
Message-ID: <188078.rc953104272@nixpkgs.nixlore.dev>
In-Reply-To: <188078.patch.caf4a8ba2281@nixpkgs.nixlore.dev>
References: <188078@nixpkgs.nixlore.dev> <188078.patch.caf4a8ba2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188078#discussion_r953104272
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/ws.nix b/pkgs/applications/window-managers/sway/ws.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-PvKpcTewajvbzUHPssBahWVcAQB3V/aMmOJ/wA0Nrv4=";
> +
> +  nativeBuildInputs = [];
> +  buildInputs = [ ];
> +
> +  # has not tests

```suggestion
  # swayws does not have any tests
```
