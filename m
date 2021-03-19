From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] zoom-us: unset Qt env variables to fix dialog boxes
Date: Fri, 19 Mar 2021 18:40:50 +0000
Message-ID: <116821.c803035766@nixpkgs.nixlore.dev>
In-Reply-To: <116821@nixpkgs.nixlore.dev>
References: <116821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116821#issuecomment-803035766
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review/Test

* [x]  Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
* Built on platform(s)
  * [x]  NixOS *x86-64*
  * [ ]  macOS
  * [ ]  other Linux distributions
* [ ]  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
* [ ]  Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
* [x]  Tested execution of all binary files (usually in `./result/bin/`)
* [ ]  Determined the impact on package closure size (by running `nix path-info -S` before and after)
* [ ]  Ensured that relevant documentation is up to date
* [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

More:

* Built package after rebasing this pull request's branch (80e3fe7a92b28ab144edf4eb54a3817432b1c929) onto current nixos-20.09 channel (12d9950bf47e0ac20d4d04e189448ee075242117).
* Tested on x86-64, in Plasma5 environment.
* Conference with audio and video working.  Participants lists shows up correctly.
