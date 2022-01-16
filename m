From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo-watch` build failure on aarch64-darwin
Date: Sun, 16 Jan 2022 04:04:52 +0000
Message-ID: <146349.c1013806567@nixpkgs.nixlore.dev>
In-Reply-To: <146349@nixpkgs.nixlore.dev>
References: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349#issuecomment-1013806567
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this, too, but `cargo install cargo-watch` also doesn't seem to work (in nix)
```
warning: In file included from objc/notify.m:1:
warning: objc/notify.h:1:9: fatal error: 'Foundation/Foundation.h' file not found
warning: #import <Foundation/Foundation.h>
warning:         ^~~~~~~~~~~~~~~~~~~~~~~~~
warning: 1 error generated.

error: failed to run custom build command for `mac-notification-sys v0.3.0`
```
Looks a lot like https://github.com/NixOS/nixpkgs/commit/78f07d0f899b750e1a1fcdbe5aeef9bb4536805c but is also reported on `mac-notification-sys` here: https://github.com/h4llow3En/mac-notification-sys/issues/28
