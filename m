From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-generate-from-perl failed for AnyEvent::AIO
Date: Thu, 12 Nov 2020 12:25:08 +0000
Message-ID: <103603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103603
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

YAML parses error.

**To Reproduce**

`nix run nixos.nix-generate-from-cpan -c nix-generate-from-cpan AnyEvent::AIO`

**Additional context**

`Perl::LanguageServer` is depended on this package.

Failed Output
```
attribute name: AnyEventAIO
module: AnyEvent::AIO
version: 1.1
package: AnyEvent-AIO-1.1.tar.gz (AnyEvent-AIO-1.1, AnyEventAIO)
path: authors/id/M/ML/MLEHMANN
downloaded to: /home/vonfry/.cpanplus/authors/id/M/ML/MLEHMANN/AnyEvent-AIO-1.1.tar.gz
sha-256: 6b105b8c641561631f533ec3423e8067a3d7d58043bf85f0f5e09d706905706b
unpacked to: /home/vonfry/.cpanplus/5.32.0/build/8j8PWDodYO/AnyEvent-AIO-1.1
CPAN::Meta::YAML failed to classify line '{' at /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0/Parse/CPAN/Meta.pm line 47.
 at /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0/CPAN/Meta.pm line 301.
 at /nix/store/j5nl2jlaa9xnjmp3pz656dqv06pqdbxg-nix-generate-from-cpan-3/bin/.nix-generate-from-cpan-wrapped line 244.
```
**Notify maintainers**

@edolstra  @rycee

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev
copying path '/nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.09.1677.e79793fd859 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager, nixos-20.09.1677.e79793fd859, nixpkgs-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixo
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103603
