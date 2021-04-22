From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala-language-server: 0.48.1 -> 0.48.2
Date: Thu, 22 Apr 2021 22:06:42 +0000
Message-ID: <120268.c825214714@nixpkgs.nixlore.dev>
In-Reply-To: <120268@nixpkgs.nixlore.dev>
References: <120268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120268#issuecomment-825214714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120268` at 3b4f769f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vala-language-server

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

vala is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/vala-language-server/default.nix:44:3:
```
   |
44 |   buildInputs = [
   |   ^
```
