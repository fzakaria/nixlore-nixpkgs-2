From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxtrotgps: 1.2.2+326 -> 1.2.2+329
Date: Tue, 09 Mar 2021 04:58:46 +0000
Message-ID: <115478.c793396349@nixpkgs.nixlore.dev>
In-Reply-To: <115478@nixpkgs.nixlore.dev>
References: <115478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115478#issuecomment-793396349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115478` at be3b1554 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- foxtrotgps <https://gist.github.com/7acaef89e74932e5b463de207af1b40b>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/foxtrotgps/default.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```
