From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Tue, 02 May 2023 18:57:51 +0000
Message-ID: <226290.c1531991995@nixpkgs.nixlore.dev>
In-Reply-To: <226290@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#issuecomment-1531991995
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cross-building a darwin gcc from linux

> macOS/Darwin is a special case, as not the whole OS is open-source. It’s only possible to cross compile between aarch64-darwin and x86_64-darwin. aarch64-darwin support was recently added, so cross compilation is barely tested.

https://nix.dev/tutorials/cross-compilation#determining-the-host-platform-config

So I would say it is fine
