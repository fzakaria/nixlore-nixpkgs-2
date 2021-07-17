From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Sat, 17 Jul 2021 18:35:59 +0000
Message-ID: <130334.rc671729572@nixpkgs.nixlore.dev>
In-Reply-To: <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r671729572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/default.nix b/pkgs/applications/terminal-emulators/coreterminal/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, callPackage
> +, cmake
> +, ninja
> +}:
> +
> +let
> +  qtermwidget = callPackage ./qtermwidget/default.nix {};
> +  libcprime = callPackage ./libcprime/default.nix {};

```suggestion
  libcprime = libsForQt5.callPackage ./libcprime { };
```
