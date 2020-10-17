From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.IOAsyncSSL: init at 0.22
Date: Sat, 17 Oct 2020 13:08:27 +0000
Message-ID: <100820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100820
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This pure-Perl addon for [IO::Async](https://search.nixos.org/packages?show=perl532Packages.IOAsync&query=IOAsync&from=0&size=30&sort=relevance&channel=unstable#disabled) extends it to allow creating TLS/SSL servers or clients via [IO::Socket::SSL](https://search.nixos.org/packages?show=perl532Packages.IOSocketSSL&query=IOSocketSSL&from=0&size=30&sort=relevance&channel=unstable#disabled).

This is a somewhat required module for other IO::Async-based code that connect/serve TLS/SSL resources, such as those in the [Net::Async namespace](https://metacpan.org/search?size=20&q=Net%3A%3AAsync).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100820
base-commit: bce139db2b2709e2e4a4b34744c72d281b21df7b
