From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.7.0 -> 1.0.0
Date: Fri, 04 Mar 2022 16:39:52 +0000
Message-ID: <162796.r900451662@nixpkgs.nixlore.dev>
In-Reply-To: <162796@nixpkgs.nixlore.dev>
References: <162796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162796#pullrequestreview-900451662
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds and tests pass on x86_64-linux and aarch64-linux

```
+ nix build --system x86_64-linux --json github:0x4A6F/nixpkgs/master-alejandra#alejandra github:0x4A6F/nixpkgs/master-alejandra#pkgsStatic.alejandra github:0x4A6F/nixpkgs/master-alejandra#pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra github:0x4A6F/nixpkgs/master-alejandra#pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra github:0x4A6F/nixpkgs/master-alejandra#pkgsCross.gnu32.pkgsStatic.alejandra github:0x4A6F/nixpkgs/master-alejandra#pkgsCross.raspberryPi.pkgsStatic.alejandra github:0x4A6F/nixpkgs/master-alejandra#vscode-extensions.kamadorueda.alejandra
+ jq -er '.[].outputs.out'
/nix/store/lswq1j5gm0g54kpmpfpflhfh1jq8lp09-alejandra-1.0.0
/nix/store/ymhlb4ksvvcbb7jr2i4innqwnh3dcfpr-alejandra-static-x86_64-unknown-linux-musl-1.0.0
/nix/store/zy9kf1xf2zyvkl4f80xdvx2f34n27inv-alejandra-static-aarch64-unknown-linux-musl-1.0.0
/nix/store/272d29nkr9hkz1aqjikxc0v3h7nwaj6f-alejandra-static-armv7l-unknown-linux-musleabihf-1.0.0
/nix/store/aqnvw2pcrk36wz4zfw1alv3fwqrh6whv-alejandra-static-i686-unknown-linux-musl-1.0.0
/nix/store/ppfindkgnq973dv9vszsr83x1q073icp-alejandra-static-armv6l-unknown-linux-musleabihf-1.0.0
/nix/store/c0aqh0kandka8cnqbqaiwsj6npssihik-vscode-extension-kamadorueda-alejandra-1.0.0

+ nix build --system aarch64-linux --json github:0x4A6F/nixpkgs/master-alejandra#alejandra
+ jq -er '.[].outputs.out'
/nix/store/dvrcgjpmb9nimi1z0nj45w1h0gvll4x6-alejandra-1.0.0
```

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
