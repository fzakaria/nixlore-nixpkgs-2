From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/manual-*.yml: update cachix / install-nix actions
Date: Sat, 03 Apr 2021 15:51:01 +0000
Message-ID: <118381.c812883586@nixpkgs.nixlore.dev>
In-Reply-To: <118381@nixpkgs.nixlore.dev>
References: <118381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118381#issuecomment-812883586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
```
## cachix-action-v9
* when the action fails, don't display a frightening traceback
* use only stable Nix commands to avoid extra Nix configuration when using flakes
* new option pushFilter: Regular expression to exclude derivations when pushing, for example "(-source$|nixpkgs.tar.gz$)". Warning: this filter doet not guarantee it will not get pushed in case the path is part of the closure of something that will get pushed.

## cachix-action-v9

* Adds support for install_options that allows passing custom installer options. Run sh <(curl -L https://nixos.org/nix/install) --help to see what's supported.
* This feature is useful for installing/testing development versions of Nix.
```
