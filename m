From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnuplot_qt
Date: Tue, 02 May 2023 07:33:22 +0000
Message-ID: <229425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229425
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *gnuplot_qt*

### Build log
```
make[2]: Leaving directory '/build/gnuplot-5.4.6'
make[1]: Leaving directory '/build/gnuplot-5.4.6'
<stdin>: In function 'main':
<stdin>:25:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:26:6: error: #error makeCWrapper: Unknown argument . /nix/store/rwgvww93dwp0dyzmhwjyd9p6nd95wiqh-set-gdfontpath-from-fontconfig.sh
/nix/store/rqhrzja0pngqlgcfd5wd0jy9ircc73jf-make-binary-wrapper-hook/nix-support/setup-hook: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/k1hs6a9l7vcpikrn5cm2x2p7xalwsiq9-gnuplot-5.4.6.drv' failed with exit code 1;
```
### Additional context

Caused by #225881. I'm working on a fix.

### Notify maintainers

@lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229425
