From: "pvgmenegasso" <pvgmenegasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typo in command shown in manual
Date: Thu, 22 Sep 2022 20:42:50 +0000
Message-ID: <192479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192479
X-GitHub-Login: pvgmenegasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The command shown on the [NixOs Manual page](https://nixpkgs-manual-sphinx-markedown-example.netlify.app/installation/installing-from-other-distro.xml.html)  about installing from another linux distro has a typo

The page says:

> Install the Nix package manager:
  Short version:
  ``` bash
      $ curl https://nixos.org/nix/install | sh$ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
  ```
it **should** say:
   ``` bash
      $ curl https://nixos.org/nix/install | $sh . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
   ```
notice the position of the **$** character on the sh command.

## Proposal

Change:

Change to the command specified at [NixOS Manual](https://nixos.org/manual/nix/stable/installation/installing-binary.html)

`$ sh <(curl -L https://nixos.org/nix/install) --no-daemon`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192479
