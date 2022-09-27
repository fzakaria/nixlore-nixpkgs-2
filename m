From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98r-SASxport-1.7.0=E2=80=99_marked_as_broken?=
Date: Tue, 27 Sep 2022 15:14:12 +0000
Message-ID: <193198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193198
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

rPackages.SASxport has been marked as broken, I wonder how. It seems like this was automated.
```
$ nix-build -A rPackages.SASxport
```
### Build log
```
error: Package ‘r-SASxport-1.7.0’ in /nix/store/ycqap4jszggfbq3qyk4y7386srq4cpqi-source/pkgs/development/r-modules/generic-builder.nix:53 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@jbedo since the package was marked broken in 6675a16146bb25c5728d340fa40e989fe24eedb9 . I wonder how the "broken" boolean was set (automatically/manually ?).

### Metadata
Using current nixos-unstable, this fork actually https://github.com/teto/nixpkgs/tree/rmarkdown-add-pandoc since I was hoping to add pandoc as an rmarkdown dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193198
