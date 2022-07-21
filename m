From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Thu, 21 Jul 2022 20:04:16 +0000
Message-ID: <168121.c1191883060@nixpkgs.nixlore.dev>
In-Reply-To: <168121@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1191883060
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is probably related to this build error I can see in the logs?
```
[19:57:01] Starting 'nwjs'...
Error: Command failed: npm ls --production=true --parseable=true
npm ERR! code ELSPROBLEMS
npm ERR! missing: backbone.marionette@~3.x.x, required by Popcorn-Time@0.4.8
npm ERR! missing: backbone.radio@^2.0.0, required by Popcorn-Time@0.4.8
npm ERR! extraneous: Popcorn-Time@ /build/source/deps/Popcorn-Time/node_modules/Popcorn-Time
npm ERR! invalid: rimraf@2.7.1 /build/source/deps/Popcorn-Time/node_modules/rimraf

npm ERR! A complete log of this run can be found in:

    at ChildProcess.exithandler (node:child_process:398:12)
    at ChildProcess.emit (node:events:527:28)
    at ChildProcess.emit (node:domain:537:15)
    at maybeClose (node:internal/child_process:1092:16)
    at Process.ChildProcess._handle.onexit (node:internal/child_process:302:5)
    at Process.callbackTrampoline (node:internal/async_hooks:130:17) {
  code: 1,
  killed: false,
  signal: null,
  cmd: 'npm ls --production=true --parseable=true'
}
```
The  build process is running fine anyway ...

I really would like to read the npm log, hope I can find it
