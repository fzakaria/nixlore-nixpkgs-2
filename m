From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Tue, 07 Sep 2021 07:29:21 +0000
Message-ID: <95903.c914061347@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-914061347
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this issue as the original goal of supporting Apple Silicon is achieved!

Our build farm is running 6 M1 macOS machines and https://www.macstadium.com/ has donated us another 5 machines that @grahamc is setting up for use in ofborg/hydra.

Nix natively installs on aarch64-darwin and we have a hydra jobset that builds 21.05 and unstable channels.

GHC has been fixed just last week, with now [over 25000 packages building on aarch64-darwin](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin).

[Documentation on how to install Nix on macOS](https://nix.dev/tutorials/install-nix#macos)

Future work:

- [nix-darwin needs to properly support aarch64-darwin](https://github.com/LnL7/nix-darwin/pull/317)
- Nix 2.4 release will bring a number of installer improvements done by @abathur 
- [aarch64-darwin support in ofborg](https://github.com/NixOS/ofborg/issues/569) as mentioned above
- [a guide on mixing nixpkgs to use x86_64-darwin as a fallback for unsupported packages](https://github.com/nix-dot-dev/nix.dev/issues/178)
- [a tutorial for getting started with Nix on macOS](https://github.com/nix-dot-dev/nix.dev/issues/129)
- [further improvements to macOS ecosystem (SDK/LLVM updates, etc) funded by the community](https://opencollective.com/nix-macos)
- RFC for official tier support 

For any issues please open bugs either here or in [Nix repository](https://github.com/NixOS/nix/issues).
