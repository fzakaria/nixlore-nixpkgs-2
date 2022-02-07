From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nim: `nimsuggest` can't open standard library
Date: Mon, 07 Feb 2022 10:11:11 +0000
Message-ID: <158456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158456
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `nimsuggest` on any file results in the following error: `Error: cannot open '/nix/store/pa9r86v360nyv5f1bd3pbkac0jd59an8-nim-unwrapped-1.6.0/lib/system.nim'`. Looking at the store path of `nim-unwrapped`, the library files are located under `nim/lib/` instead of `lib/`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nim` or `nim-unwrapped`
2. `nimsuggest path/to/nim/file.nim`

### Expected behavior
`nimsuggest` runs on the specified file

### Notify maintainers
@ehmry 

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.6.0`
 - channels(bandithedoge): `"darwin, home-manager, nixpkgs-22.05pre348720.b05d2077ebe"`
 - channels(root): `"nixpkgs-22.05pre345869.46821ea01c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158456
