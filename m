From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Tue, 23 Feb 2021 21:11:33 +0000
Message-ID: <114168.c784515605@nixpkgs.nixlore.dev>
In-Reply-To: <114168@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#issuecomment-784515605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114168` at 1607d00c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- io <https://gist.github.com/700a553104862e943fdefa66b30237b3>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/io/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
