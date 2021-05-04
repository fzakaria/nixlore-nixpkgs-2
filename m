From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Tue, 04 May 2021 05:30:25 +0000
Message-ID: <121652.c831691997@nixpkgs.nixlore.dev>
In-Reply-To: <121652@nixpkgs.nixlore.dev>
References: <121652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121652#issuecomment-831691997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121652` at 3e44d5bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cagebreak

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pandoc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/window-managers/cagebreak/default.nix:44:3:
```
   |
44 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 121652` at 3e44d5bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cagebreak
