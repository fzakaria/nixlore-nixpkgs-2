From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.12.0 -> 3.14.2
Date: Fri, 02 Oct 2020 09:32:42 +0000
Message-ID: <99372.c702626989@nixpkgs.nixlore.dev>
In-Reply-To: <99372@nixpkgs.nixlore.dev>
References: <99372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99372#issuecomment-702626989
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test via `nixpkgs-review pr 99372` does fail!!!
Edit: Concerned rebar3 v3.14.1

```
builder for '/nix/store/8iplq7ld9b9vxzjqgd0y9jcz51gqyy2f-rebar3-3.14.1.drv' failed with exit code 1; last 10 log lines:
  patching sources
  configuring
  no configure script, doing nothing
  building
  Error: Unable to fetch package providers 1.8.1: failed connect
  Error: Unable to fetch package getopt 1.0.1: failed connect
  Error: Unable to fetch package cf 0.3.1: failed connect
  Error: Unable to fetch package erlware_commons 1.3.1: failed connect
  /build/source/_build/default/lib/erlware_commons/src/ec_dictionary.erl:none: no such file or directory

cannot build derivation '/nix/store/xws4l7fwz72ph7wmnwl3ahjlm7wn805k-relx-exe-3.32.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/1vxi9fzaf6fggm727r4pla8xn77qkkq3-rebar3-3.14.1.drv' failed with exit code 1; last 10 log lines:
  patching sources
  configuring
  no configure script, doing nothing
  building
  Error: Unable to fetch package providers 1.8.1: failed connect
  Error: Unable to fetch package getopt 1.0.1: failed connect
  Error: Unable to fetch package cf 0.3.1: failed connect
  Error: Unable to fetch package erlware_commons 1.3.1: failed connect
  /build/source/_build/default/lib/erlware_commons/src/ec_dictionary.erl:none: no such file or directory
```

So I'm probably the wrong person to update `rebar3`.
As I've already mentioned to not understanding what's going on in this builder.
→ [discourse.nixos.org](https://discourse.nixos.org/t/state-of-the-beam-ecosystem-in-nix/4202/13)

So please close, if this PR is worthless...
