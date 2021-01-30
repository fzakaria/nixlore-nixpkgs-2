From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gradle: 6.7 -> 6.8.1
Date: Sat, 30 Jan 2021 13:22:00 +0000
Message-ID: <111311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111311
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New Gradle release(s). Previous version packaged was 6.7, this MR packages 6.8.1, versions 6.7.1 and 6.8 have been released in the meantime. Notes:

  * https://docs.gradle.org/6.8.1/release-notes.html (released on 2021-01-22)
  * https://docs.gradle.org/6.8/release-notes.html (released on 2021-01-08)
  * https://docs.gradle.org/6.7.1/release-notes.html (released on 2020-11-16)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Mentioning some people that are likely to review/merge, hope that's okay:

 * @p-h because you did the previous upgrade from 6.6 to 6.7 in #101762.
 * @Ma27 because you merged the previous upgrade from 6.6 to 6.7 in #101762.
 * @alyssais because you merged the upgrade from 6.5 to 6.6 in #95322
 * @petabyteboy because you are listed as maintainer for `mindustry`, which referenced `gradle_6_7` explicitly. I changed this reference to `gradle_6_8`, which should be reasonably safe.

Let's keep Gradle fresh :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111311
base-commit: 5efbf24b6766101bea76c454dcbab113875872c6
