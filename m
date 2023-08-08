From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 15:56:18 +0000
Message-ID: <247714.c1669883220@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1669883220
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah that was supposed to be a different option

to clarify, here are the options:
- within the `zig` package
- as `passthru`s (`zig.hook`, `zig_0_9.setupHook`)
- as separate attributes (`zigHook`, `zig0_11Hook`, `zigHook0_9`)
- be separated into multiple hooks that handle each phase
