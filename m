From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Tue, 22 Nov 2022 23:57:56 +0000
Message-ID: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching firefox on wayland it is not able to access the GPU.

### Steps To Reproduce
Steps to reproduce the behavior:
Set up wayland using wlroots and nvidia, either hyprland or sway
with nvidia enable vaapi driver and follow the steps

### Expected behavior
GPU to be detected and hardware accelerated decode enabled

### Screenshots
```console
[jrgiacone@nixos:~]$ firefox
[GFX1-]: No GPUs detected via PCI
```
### Additional context
When switching to X11 gpu is recognized in firefox

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[jrgiacone@nixos:~/flake]$ nix-shell -p nix-info --run "nix-info -m"
these 33 paths will be fetched (58.35 MiB download, 267.47 MiB unpacked):
  /nix/store/1s3ifgirxw3x89b64a6sg6pxydgz8cr1-findutils-4.9.0
  /nix/store/1wf98fslhfph028xhkxdbp3q8y8rhr02-diffutils-3.8
  /nix/store/25nm17pd42qmyczrkh80ya2hh9jvgp0g-gnumake-4.3
  /nix/store/2bg235ac1s6cpxwr1pjagn6bj8q2425l-gcc-wrapper-11.3.0
  /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux
  /nix/store/4xynblhic6sq4paq2ra4ql535yyvracs-glibc-2.35-163-bin
  /nix/store/5a3k6k06abh6wzpgll6hadvsnxd9gc5z-attr-2.5.1
  /nix/store/71lr8dndinlkiyjmdcgi8kq2xhjdchn6-xz-5.2.7-bin
  /nix/store/7bdilcs9ygs5dwynn798f26060fggp7g-patchelf-0.15.0
  /nix/store/8n0vynbqbdwv1chfs3y4byf6v50pra99-readline-8.1p2
  /nix/store/8xmmwmb6r6hc6f3cdh64mbi138p96vpg-gcc-11.3.0
  /nix/store/9za4bb6zxwwz6jcd2v6dd84801gh41vj-ncurses-6.3-p20220507
  /nix/store/acslph124hwcca3dkccd7ybl7wmc5j3p-gzip-1.12
  /nix/store/aqzcdb4xzpqdz40jg9fyrzjh0kxxyg41-expand-response-params
  /nix/store/bj1i5gr4l6p5pkcfyp48mni85d2ydz71-binutils-wrapper-2.39
  /nix/store/c4ljcavrnmdm28dcm8vld2szg9raj36r-acl-2.3.1
  /nix/store/dxz4jr6gj2day09ribxiai0406p64nm0-file-5.43
  /nix/store/jvhh6i1647pn2f1kay9xk8b7i8acdjh1-gnused-4.8
  /nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info
  /nix/store/m2jgkyyr88nmxil78c4jx1sh4xzw7y1v-gnutar-1.34
  /nix/store/ng9ympy1v966rmp0d00yaj87n7f8cn38-gmp-with-cxx-stage4-6.2.1
  /nix/store/pky549lagmy659wh8rabiy0aydq4xv6h-linux-headers-6.0
  /nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39
  /nix/store/pq5rfrihdhhj6aqjh9ix8dycgp55ij8p-gawk-5.1.1
  /nix/store/rcr0k2c7yl708k264k2jb9f6zdzglbz7-bash-interactive-5.1-p16
  /nix/store/rxsp481311w6d2ci16q2c0mx9wv46bjw-glibc-2.35-163-dev
  /nix/store/sd3bp6jgzgzgpknhzwi85k6b8psjda9f-pcre-8.45
  /nix/store/sqypvzmrsl8hil564xfk8n5w51gq47h0-gnugrep-3.7
  /nix/store/swgaxaxg1xp8wbydgz6dy0hdip8kbgid-ed-1.18
  /nix/store/van5xy9axychdx2q7b4mv9apqhxfng3b-bzip2-1.0.8-bin
  /nix/store/xjk7y6cbxn8g54b0fh67rs1h69g62hnl-patch-2.7.6
  /nix/store/xq4g38m5ppg78z7bzfxyy2s8ii693k74-coreutils-9.1
  /nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16
copying path '/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16' from 'https://cache.nixos.org'...
copying path '/nix/store/pq5rfrihdhhj6aqjh9ix8dycgp55ij8p-gawk-5.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5a3k6k06abh6wzpgll6hadvsnxd9gc5z-attr-2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/van5xy9axychdx2q7b4mv9apqhxfng3b-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/swgaxaxg1xp8wbydgz6dy0hdip8kbgid-ed-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/aqzcdb4xzpqdz40jg9fyrzjh0kxxyg41-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/dxz4jr6gj2day09ribxiai0406p64nm0-file-5.43' from 'https://cache.nixos.org'...
copying path '/nix/store/25nm17pd42qmyczrkh80ya2hh9jvgp0g-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jvhh6i1647pn2f1kay9xk8b7i8acdjh1-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/acslph124hwcca3dkccd7ybl7wmc5j3p-gzip-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/pky549lagmy659wh8rabiy0aydq4xv6h-linux-headers-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9za4bb6zxwwz6jcd2v6dd84801gh41vj-ncurses-6.3-p20220507' from 'https://cache.nixos.org'...
copying path '/nix/store/7bdilcs9ygs5dwynn798f26060fggp7g-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/71lr8dndinlkiyjmdcgi8kq2xhjdchn6-xz-5.2.7-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4xynblhic6sq4paq2ra4ql535yyvracs-glibc-2.35-163-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ng9ympy1v966rmp0d00yaj87n7f8cn38-gmp-with-cxx-stage4-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/sd3bp6jgzgzgpknhzwi85k6b8psjda9f-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/c4ljcavrnmdm28dcm8vld2szg9raj36r-acl-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xjk7y6cbxn8g54b0fh67rs1h69g62hnl-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/m2jgkyyr88nmxil78c4jx1sh4xzw7y1v-gnutar-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/xq4g38m5ppg78z7bzfxyy2s8ii693k74-coreutils-9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sqypvzmrsl8hil564xfk8n5w51gq47h0-gnugrep-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/8n0vynbqbdwv1chfs3y4byf6v50pra99-readline-8.1p2' from 'https://cache.nixos.org'...
copying path '/nix/store/rxsp481311w6d2ci16q2c0mx9wv46bjw-glibc-2.35-163-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1wf98fslhfph028xhkxdbp3q8y8rhr02-diffutils-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/1s3ifgirxw3x89b64a6sg6pxydgz8cr1-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rcr0k2c7yl708k264k2jb9f6zdzglbz7-bash-interactive-5.1-p16' from 'https://cache.nixos.org'...
copying path '/nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/8xmmwmb6r6hc6f3cdh64mbi138p96vpg-gcc-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bj1i5gr4l6p5pkcfyp48mni85d2ydz71-binutils-wrapper-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/2bg235ac1s6cpxwr1pjagn6bj8q2425l-gcc-wrapper-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11.20221121.20fc948`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(jrgiacone): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202454
