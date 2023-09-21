From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Thu, 21 Sep 2023 19:29:16 +0000
Message-ID: <256491.c1730173386@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1730173386
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that this sudo-rs module contains both sudo and sudo-rs support, would it make sense to name it sudo-experimental or sudo-exp for short and use that as a sort of testing ground for sudo-related changes? This might also prove useful in the future, for example to try alternatives to SETENV (which is arround to allow user-profile binaries to be ran via sudo)

No, I think it should be named `sudo-rs` as it is clearly the module for the Rust reimplementation of sudo.

If we want a `sudo-experimental`, the changes should be done in an experimental branch on the sudo module IMHO. Because they will be anyway sent to the sudo maintainer at some point so…
