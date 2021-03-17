From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbeans: 12.2 -> 12.3
Date: Wed, 17 Mar 2021 06:35:52 +0000
Message-ID: <116586.c800835674@nixpkgs.nixlore.dev>
In-Reply-To: <116586@nixpkgs.nixlore.dev>
References: <116586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116586#issuecomment-800835674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116586` at 5a3b1026 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netbeans <https://gist.github.com/16d796065f6dd2c829b29317bf1e939e>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/netbeans/default.nix:60:3:
```
   |
60 |   buildInputs = [ perl python unzip libicns imagemagick ];
   |   ^
```
--------

Result of `nixpkgs-review pr 116586` at 5a3b1026 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netbeans <https://gist.github.com/47516112c8990be7f2289b02d793101d>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/netbeans/default.nix:60:3:
```
   |
60 |   buildInputs = [ perl python unzip libicns imagemagick ];
   |   ^
```
