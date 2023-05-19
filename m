From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .narinfo is corrupt, cannot install software and cannot update after gc
Date: Fri, 19 May 2023 09:41:07 +0000
Message-ID: <232802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232802
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
.narinfo is corrupt, cannot install software and cannot update after gc

### Steps To Reproduce
Steps to reproduce the behavior:
nix-collect-garbage
sudo nix-collect-garbage

### Expected behavior
sudo nixos-rebuild switch --upgrade

```
error (ignored): error: NAR info file 'fi1521530hy97gwjfdlgiqb4wad2g13d.narinfo' is corrupt
error (ignored): error: NAR info file 'qpyvs8xzd60f7pflj8bvpnkn908qa60w.narinfo' is corrupt
error (ignored): error: NAR info file 'qxra1290w7hwli8rn4qzzsaz0qsgnvn6.narinfo' is corrupt
error (ignored): error: NAR info file '3hnkf4972i1555cbr0l7r73wlf0xf36j.narinfo' is corrupt
error (ignored): error: NAR info file '64vcf3x48sjfckvwzbdsr3a9yjf0jcbq.narinfo' is corrupt
error (ignored): error: NAR info file 'fi1521530hy97gwjfdlgiqb4wad2g13d.narinfo' is corrupt
error (ignored): error: NAR info file 'b43rkqha62fb6nhgklr0nlyjww3b18ys.narinfo' is corrupt
error (ignored): error: NAR info file 'xxf4yg2ds8dpg3wihsyl0fjslncp1lnl.narinfo' is corrupt
error (ignored): error: NAR info file 'iczlqwdj10xiz3mmms6adnra0mn3ljk1.narinfo' is corrupt
error (ignored): error: NAR info file 'i710kr23gila97nns4hl4s91igcw63gg.narinfo' is corrupt
error (ignored): error: NAR info file '0jmdsgfnd6aakxdr0sl5l7zzfs59hdrw.narinfo' is corrupt
error (ignored): error: NAR info file 'hsji8dkz2azgn3ylyzx9898qyrf46axv.narinfo' is corrupt
error (ignored): error: NAR info file 'phpj49r6iglnj5kpln2jrrwd21573q0k.narinfo' is corrupt
error (ignored): error: NAR info file 'cxjiscgcyzd00q8q3cz6r39ldgrxjy6z.narinfo' is corrupt
error: NAR info file 'c0v8n712v03abb1cklvsgfy59v5jfx4s.narinfo' is corrupt

```
### Screenshots


### Additional context


### Notify maintainers


### Metadata

```console
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 22.11 (Raccoon), 22.11.3253.eac7da7b519`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jcleng): `"nixpkgs"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/home/jcleng/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232802
