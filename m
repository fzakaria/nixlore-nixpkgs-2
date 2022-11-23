From: "moba1" <moba1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubectx version is wrong
Date: Wed, 23 Nov 2022 14:42:52 +0000
Message-ID: <202532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202532
X-GitHub-Login: moba1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
kubectx prints incorrect version: `v0.0.0+unknown`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install kubectx 0.9.4
2. run `kubectx -V`

### Expected behavior
`kubectx -V` prints `v${version}` (`${version}` is kubectx version).
For example, `kubectx -V` prints `v0.9.4` under v0.9.4

### Screenshots
![screenshot](https://user-images.githubusercontent.com/10000486/203574468-ea78355c-9ec2-46c8-a206-43a1c8290f32.png)

### Additional context
Nothing.

### Notify maintainers
@jlesquembre

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 5.15.74.2-microsoft-standard-WSL2, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.11.1`
- channels(moba): `"home-manager, nixpkgs"`
- nixpkgs: `/home/moba/.nix-defexpr/channels/nixpkgs`

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 9 paths will be fetched (51.84 MiB download, 230.68 MiB unpacked):
  /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39
  /nix/store/1d6ian3r8kdzspw8hacjhl3xkp40g1lj-binutils-wrapper-2.39
  /nix/store/1gf2flfqnpqbr1b4p4qz2f72y42bs56r-gcc-11.3.0
  /nix/store/4pqv2mwdn88h7xvsm7a5zplrd8sxzvw0-glibc-2.35-163-dev
  /nix/store/a1ad8qiqqb9fpg5a9rhlkm44s02sr61p-expand-response-params
  /nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info
  /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0
  /nix/store/i38jcxrwa4fxk2b7acxircpi399kyixw-linux-headers-6.0
  /nix/store/kmfaajdpyyyg319vfqni5jm9wkxjmf73-stdenv-linux
copying path '/nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/a1ad8qiqqb9fpg5a9rhlkm44s02sr61p-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/i38jcxrwa4fxk2b7acxircpi399kyixw-linux-headers-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4pqv2mwdn88h7xvsm7a5zplrd8sxzvw0-glibc-2.35-163-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1d6ian3r8kdzspw8hacjhl3xkp40g1lj-binutils-wrapper-2.39' from 'https://cache.nixos.org'...
copying path '/nix/store/1gf2flfqnpqbr1b4p4qz2f72y42bs56r-gcc-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kmfaajdpyyyg319vfqni5jm9wkxjmf73-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74.2-microsoft-standard-WSL2, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(moba): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/moba/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202532
