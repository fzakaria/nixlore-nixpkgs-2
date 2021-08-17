From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-embedded: 2.4.11 -> 2.5.1
Date: Tue, 17 Aug 2021 22:34:21 +0000
Message-ID: <134259.c900675698@nixpkgs.nixlore.dev>
In-Reply-To: <134259@nixpkgs.nixlore.dev>
References: <134259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134259#issuecomment-900675698
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134259` at bc0699b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- moonlight-embedded

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/moonlight-embedded/default.nix:22:3:
```
   |
22 |   buildInputs = [
   |   ^
```
