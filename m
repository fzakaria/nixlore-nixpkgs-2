From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hashes broken for all patches from `hg.libsdl.org`
Date: Wed, 16 Jun 2021 17:35:10 +0000
Message-ID: <127114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127114
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
hashes broken for all patches from `hg.libsdl.org`

For example, evaluating of 
https://github.com/NixOS/nixpkgs/blob/d86f21194aed2b84256509d05f0a527a8c063229/pkgs/development/libraries/SDL/default.nix#L74-L78

results in
```
hash mismatch in fixed-output derivation '/nix/store/4f1idknj4p6rnsbx5rlw2shjzv10kik7-0aade9c0203f':
  wanted: sha256:1y9izncjlqvk1mkz1pkl9lrk9s452cmg2izjjlqqrhbn8279xy50                               
  got:    sha256:0g458iv6pp9sikdch6ms8svz60lf5ks2q5wgid8s9rydhk98lpp5                               
```

Affected versions: at least from `20.03` to `master`

The files are not uploaded to `tarballs.nixos.org`, so I do not know where to get them

Updating hashes is a weird option because it causes mass rebuild

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127114
