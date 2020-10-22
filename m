From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Thu, 22 Oct 2020 11:37:39 +0000
Message-ID: <101223.c714433499@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-714433499
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've already made it.

To try it out:
```sh
git clone https://gitlab.com/zanc/overlays.git
cd overlays
nix-env -i -E 'f: with import <nixpkgs> { overlays = import ./overlays.nix; config.allowUnfree = true; }; [ microsoft-edge-stable microsoft-edge-beta microsoft-edge-dev ]'
```
