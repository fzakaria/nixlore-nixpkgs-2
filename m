From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 1.5 -> 1.6
Date: Wed, 17 Mar 2021 18:11:28 +0000
Message-ID: <116650.c801301026@nixpkgs.nixlore.dev>
In-Reply-To: <116650@nixpkgs.nixlore.dev>
References: <116650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116650#issuecomment-801301026
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116650` at 84858b3a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rpi-imager <https://gist.github.com/e910039a58aa5a2cc74e0b71f0b26f60>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/rpi-imager/default.nix:29:3:
```
   |
29 |   buildInputs = [
   |   ^
```
