From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_keybase:_6.0.2_=E2=86=92_6.0.4?=
Date: Wed, 01 Mar 2023 20:09:03 +0000
Message-ID: <219045.c1450782736@nixpkgs.nixlore.dev>
In-Reply-To: <219045@nixpkgs.nixlore.dev>
References: <219045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219045#issuecomment-1450782736
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p 'keybase.overrideAttrs (oldAttrs: rec { version = "6.0.4"; src = fetchFromGitHub { owner = "keybase"; repo = "client"; rev = "v${version}"; sha256 = "sha256-MmXC2Jfeb7tddPgAG+PDy2jfjUxG098WpqO4sagGfjI=";}; vendorSha256 = null;})'
```

```
nix-shell -p 'keybase.overrideAttrs (oldAttrs: rec { version = "6.0.4"; src = fetchFromGitHub { owner = "keybase"; repo = "client"; rev = "v${version}"; sha256 = "sha256-MmXC2Jfeb7tddPgAG+PDy2jfjUxG098WpqO4sagGfjI=";}; vendorSha256 = lib.fakeHash;})'
```
