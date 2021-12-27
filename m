From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 18:40:21 +0000
Message-ID: <152021.c1001695410@nixpkgs.nixlore.dev>
In-Reply-To: <152021@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#issuecomment-1001695410
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
StartiStarting process 'command 'xcrun''. Working directory: /private/tmp/nix-build-ghidra-deps-10.1.1.drv-0/source Command: xcrun --show-sdk-path

FAILURE: Build failed with an exception.

* What went wrong:
A problem occurred configuring project ':Decompiler'.
> Exception thrown while executing model rule: NativeBinaryRules#assignTools(NativeBinarySpec, NativeToolChainRegistryInternal, ProjectLayout)
   > A problem occurred starting process 'command 'xcrun''
ng process 'command 'xcrun''. Working directory: /private/tmp/nix-build-ghidra-deps-10.1.1.drv-0/source Command: xcrun --show-sdk-path

FAILURE: Build failed with an exception.

* What went wrong:
A problem occurred configuring project ':Decompiler'.
> Exception thrown while executing model rule: NativeBinaryRules#assignTools(NativeBinarySpec, NativeToolChainRegistryInternal, ProjectLayout)
   > A problem occurred starting process 'command 'xcrun''

```
