From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 2.0.6 -> 2.0.7
Date: Tue, 04 May 2021 22:32:26 +0000
Message-ID: <121735.c832291407@nixpkgs.nixlore.dev>
In-Reply-To: <121735@nixpkgs.nixlore.dev>
References: <121735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121735#issuecomment-832291407
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121735` at 475abc47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- grepm
- mutt (mutt-with-sidebar)

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/mutt/default.nix:42:3:
```
   |
42 |   buildInputs =
   |   ^
```
--------

Result of `nixpkgs-review pr 121735` at 475abc47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- grepm
- mutt (mutt-with-sidebar)
