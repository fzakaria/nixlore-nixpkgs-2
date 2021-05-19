From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-podcasts: removed cmake from dependencies
Date: Wed, 19 May 2021 05:54:01 +0000
Message-ID: <123623.c843767824@nixpkgs.nixlore.dev>
In-Reply-To: <123623@nixpkgs.nixlore.dev>
References: <123623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123623#issuecomment-843767824
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123623` at 8990f68d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tests.trivial

  1 package built successfully:

- gnome-podcasts

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/gnome-podcasts/default.nix:53:3:
```
   |
53 |   buildInputs = [
   |   ^
```
