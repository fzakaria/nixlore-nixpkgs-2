From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Tue, 20 Apr 2021 17:23:21 +0000
Message-ID: <119963.c823463470@nixpkgs.nixlore.dev>
In-Reply-To: <119963@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#issuecomment-823463470
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119963` at b6ba402a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cagebreak

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pandoc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/window-managers/cagebreak/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
