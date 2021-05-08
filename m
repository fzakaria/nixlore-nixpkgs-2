From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tapview: init at 1.1
Date: Sat, 08 May 2021 03:55:12 +0000
Message-ID: <122136.c835062768@nixpkgs.nixlore.dev>
In-Reply-To: <122136@nixpkgs.nixlore.dev>
References: <122136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122136#issuecomment-835062768
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122136` at 69211fc5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tapview

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

asciidoctor is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/tapview/default.nix:11:3:
```
   |
11 |   buildInputs = [ asciidoctor ];
   |   ^
```
