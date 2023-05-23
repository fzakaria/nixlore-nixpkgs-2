From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasia-archive: init at 0.1.10
Date: Tue, 23 May 2023 19:04:35 +0000
Message-ID: <232290.c1559984823@nixpkgs.nixlore.dev>
In-Reply-To: <232290@nixpkgs.nixlore.dev>
References: <232290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290#issuecomment-1559984823
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've tried switching to `buildNpmPackage` and I'm running into a bit of an issue:

```
error: builder for '/nix/store/c3xmvwdj7b1gj4glqyb4jn5n4yxjq0bl-fantasia-archive-0.1.10.drv' failed with exit code 127;
       last 10 log lines:
       > node_modules/@quasar/app/bin/quasar-ext: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/6aphgr19pzc8v416zaf6vbs7r9jsbajp-nodejs-18.16.0/bin/node"
       > npm ERR! code 127
       > npm ERR! path /build/source/node_modules/leveldown
       > npm ERR! command failed
       > npm ERR! command sh -c node-gyp-build
       > npm ERR! sh: line 1: /build/source/node_modules/.bin/node-gyp-build: cannot execute: required file not found
       > 
       > npm ERR! Log files were not written due to an error writing to the directory: /nix/store/x4h2i7z007k46h9l4csvspsam9p2g3nr-fantasia-archive-0.1.10-npm-deps/_logs
       > npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       > 
       For full logs, run 'nix log /nix/store/c3xmvwdj7b1gj4glqyb4jn5n4yxjq0bl-fantasia-archive-0.1.10.drv'.
```

Any ideas what's going wrong?
