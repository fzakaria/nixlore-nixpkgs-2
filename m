From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-server and openvscode-server both broken
Date: Mon, 30 Jan 2023 12:20:42 +0000
Message-ID: <212956.c1408521679@nixpkgs.nixlore.dev>
In-Reply-To: <212956@nixpkgs.nixlore.dev>
References: <212956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212956#issuecomment-1408521679
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[12:20:02] 'vscode-reh-web-linux-x64-min' errored after 6.95 min
[12:20:02] Error: Command failed: /nix/store/b860q13vl4y1rx4zp16xc22cnlrxgdyn-nodejs-16.19.0/bin/node /build/source/lib/vscode/extensions/notebook-renderers/esbuild.js --outputRoot /build/source/lib/vscode/.build/extensions/notebook-renderers
panic: interface conversion: interface {} is nil, not bool

goroutine 21 [running]:
main.(*serviceType).handleBuildRequest(0xc00011bda0, 0x0?, 0xc00011be30?)
        github.com/evanw/esbuild/cmd/esbuild/service.go:576 +0x1066
main.(*serviceType).handleIncomingPacket.func2()
        github.com/evanw/esbuild/cmd/esbuild/service.go:235 +0x68
created by main.(*serviceType).handleIncomingPacket
        github.com/evanw/esbuild/cmd/esbuild/service.go:233 +0xfda

    at ChildProcess.exithandler (node:child_process:402:12)
    at ChildProcess.emit (node:events:513:28)
    at ChildProcess.emit (node:domain:552:15)
    at maybeClose (node:internal/child_process:1100:16)
    at Socket.<anonymous> (node:internal/child_process:458:11)
    at Socket.emit (node:events:513:28)
    at Socket.emit (node:domain:552:15)
    at Pipe.<anonymous> (node:net:301:12)
    at Pipe.callbackTrampoline (node:internal/async_hooks:130:17)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error: builder for '/nix/store/qsv37r10hgdmgadpjl43953g7j0c0iqm-code-server-4.8.3.drv' failed with exit code 1
```
