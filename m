From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin opensource packages are no longer available
Date: Tue, 15 Nov 2022 17:14:38 +0000
Message-ID: <201348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201348
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Project name
This is in the file: `pkgs/os-specific/darwin/apple-source-releases/macos-11.0.1.nix`

###### Notify maintainers

maintainers: ???

###### Note for maintainers

`bootstrap_cmds`, for example, is given at version 121, but fails to download from every machine I've tried:
```
wget http://www.opensource.apple.com/tarballs/bootstrap_cmds/bootstrap_cmds-121.tar.gz
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201348
