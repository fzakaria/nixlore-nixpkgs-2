From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ripgrep-all-0.9.6_fish-completions
Date: Sun, 20 Aug 2023 15:33:34 +0000
Message-ID: <250373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250373
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building the system configuration...
error: builder for '/nix/store/md5x85n2jdc3rxxi8i8nbb63g3qvp866-ripgrep-all-0.9.6.drv' failed with exit code 1;
       last 25 log lines:
       > adapter: zip
       > adapter: tar
       > adapter: poppler
       > adapter: poppler
       > adapter: zip
       > adapter: poppler
       > adapter: pandoc
       > Unknown option --atx-headers.
       > Try pandoc --help for more information.
       > Error: Broken pipe (os error 32)
       > -------------------------------------------------------------------------------
       > exampledir/tar/test.tar.bz2: preprocessor command failed: '"/nix/store/z8d0i9krp1f48sgvyzki48sd8bv2dkpj-ripgrep-all-0.9.6/bin/rga-preproc" "exampledir/tar/test.tar.bz2"':
       > -------------------------------------------------------------------------------
       > adapter: decompress
       > adapter: tar
       > adapter: poppler
       > adapter: poppler
       > adapter: zip
       > adapter: poppler
       > adapter: pandoc
       > Unknown option --atx-headers.
       > Try pandoc --help for more information.
       > Error: Broken pipe (os error 32)
       > -------------------------------------------------------------------------------
       > ERROR: test1 failed! Could not find the word 'hello' 26 times in the sample data.
       For full logs, run 'nix log /nix/store/md5x85n2jdc3rxxi8i8nbb63g3qvp866-ripgrep-all-0.9.6.drv'.
error: 1 dependencies of derivation '/nix/store/41qsd7h5x8fa1cxyfmr7cdk2lg7nranq-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p3r52w6xd91g638clpf5rx2n6kg0566i-ripgrep-all-0.9.6_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1fkflds02l0hk8vwjgdnrwrj0r3h8lmh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ffh8wc8hhkiv1gcqgvxw3i7dnn6f6alv-nixos-system-23.11.19700101.dirty.drv' failed to build

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250373
