From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.0.1 -> 5.1.1
Date: Mon, 08 May 2023 11:31:19 +0000
Message-ID: <228372.c1538209661@nixpkgs.nixlore.dev>
In-Reply-To: <228372@nixpkgs.nixlore.dev>
References: <228372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228372#issuecomment-1538209661
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to help out and provide a PR to update yubioath-flutter to 6.2.0, unfortunately I'm uncertain how to update `src.hash` and `vendorHash` for `yubioath-flutter` as 

```
% /usr/bin/env NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix shell --impure nixpkgs#yubioath-flutter
error: unsupported version/system: 2.19.6/aarch64-darwin
```
