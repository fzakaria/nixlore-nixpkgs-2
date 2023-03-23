From: "storopoli" <storopoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sparrow
Date: Thu, 23 Mar 2023 09:48:30 +0000
Message-ID: <222691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222691
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *sparrow*

### Build log
```
error: builder for '/nix/store/gi4ws8hh7d7r1mpl1id1v2d46j6fyh04-sparrow-modules-1.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/89g7v0drv1dk749rf2jj6n1lw85c1hg3-sparrow-modules-1.7.1/modules/javafx.graphics/libprism_es2.so
       > error: auto-patchelf could not satisfy dependency libpangoft2-1.0.so.0 wanted by /nix/store/89g7v0drv1dk749rf2jj6n1lw85c1hg3-sparrow-modules-1.7.1/modules/javafx.graphics/libjavafx_font_pango.so
       > error: auto-patchelf could not satisfy dependency libpango-1.0.so.0 wanted by /nix/store/89g7v0drv1dk749rf2jj6n1lw85c1hg3-sparrow-modules-1.7.1/modules/javafx.graphics/libjavafx_font_pango.so
       > error: auto-patchelf could not satisfy dependency libgobject-2.0.so.0 wanted by /nix/store/89g7v0drv1dk749rf2jj6n1lw85c1hg3-sparrow-modules-1.7.1/modules/javafx.graphics/libjavafx_font_pango.so
       > error: auto-patchelf could not satisfy dependency libglib-2.0.so.0 wanted by /nix/store/89g7v0drv1dk749rf2jj6n1lw85c1hg3-sparrow-modules-1.7.1/modules/javafx.graphics/libjavafx_font_pango.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1456: pop_var_context: head of shell_variables not a function context
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/gi4ws8hh7d7r1mpl1id1v2d46j6fyh04-sparrow-modules-1.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/6qavsk22n16824bgil6k3vfq9s6i7jgf-sparrow-1.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nmnv0qbckjkz438vfw4157ydshv202xc-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1cb1za6xjl36blp1nqpgcgm3wnyn5s16-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zk611bnixnhg548xqihlph1c1xd1vr9j-nixos-system-framework-23.05.20230321.19cf008.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@emmanuelrosa
@emmanuelrosa_1000101

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mk5p8a7rqx54qdy557chl7l5cq8kjrgl-nix-info
copying path '/nix/store/mk5p8a7rqx54qdy557chl7l5cq8kjrgl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05.20230321.19cf008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222691
