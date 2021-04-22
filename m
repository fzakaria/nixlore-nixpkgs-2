From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.1 -> 0.21.2
Date: Thu, 22 Apr 2021 09:14:50 +0000
Message-ID: <120178.c824678639@nixpkgs.nixlore.dev>
In-Reply-To: <120178@nixpkgs.nixlore.dev>
References: <120178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120178#issuecomment-824678639
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 120178`

```
1 package updated:
elixir-ls

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/main/.cache/nixpkgs-review/pr-120178-1/build.nix
error: --- Error ------------------------------------------------------------------ nix
builder for '/nix/store/1alx4m9i428pmayzqb0ah51wc0d6g3fg-source.drv' failed with exit code 1; last 10 log lines:
   * [new tag]         v0.5.0            -> v0.5.0
   * [new tag]         v0.6.0            -> v0.6.0
   * [new tag]         v0.6.2            -> v0.6.2
   * [new tag]         v0.6.3            -> v0.6.3
   * [new tag]         v0.6.4            -> v0.6.4
   * [new tag]         v0.6.5            -> v0.6.5
   * [new tag]         v0.7.0            -> v0.7.0
  fatal: Not a valid object name
  Unrecognized git object type:
  Unable to checkout refs/tags/v{version} from https://github.com/elixir-lsp/elixir-ls.git.
error: --- InvalidPath ------------------------------------------------------------ nix
path '/nix/store/4vp6pnpvn8kl2arrn4gdlxmxnl58iz23-source' is not valid

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/120178

1 package failed to build:
elixir_ls

error: --- Error ------------------------------------------------------------------ nix
build log of '/nix/store/wa2ksyah3iigqqvc4pwfn9d813wlbyyg-elixir-ls-0.7.0.drv' is not available
```

@happysalada Hi, I thought this would be a quick one - but sadly not.
