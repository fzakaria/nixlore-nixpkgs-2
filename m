From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Disnix style fixes
Date: Thu, 06 May 2021 18:06:39 +0000
Message-ID: <121936.c833744394@nixpkgs.nixlore.dev>
In-Reply-To: <121936@nixpkgs.nixlore.dev>
References: <121936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121936#issuecomment-833744394
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121936` at 77295e7e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dydisnix

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/package-management/disnix/dydisnix/default.nix:17:3:
```
   |
17 |   buildInputs = [ glib libxml2 libxslt getopt nix disnix libiconv gettext ];
   |   ^
```
--------

Result of `nixpkgs-review pr 121936` at 77295e7e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dydisnix
