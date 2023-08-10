From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Icon-Shelf
Date: Thu, 10 Aug 2023 17:02:47 +0000
Message-ID: <245924.c1673588490@nixpkgs.nixlore.dev>
In-Reply-To: <245924@nixpkgs.nixlore.dev>
References: <245924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245924#issuecomment-1673588490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to package it myself, at which I am undeniably bad at, I encountered these errors:
```
npm ERR! code EAI_AGAIN
npm ERR! syscall getaddrinfo
npm ERR! errno EAI_AGAIN
npm ERR! request to https://registry.npmjs.org/yocto-queue/-/yocto-queue-0.1.0.tgz failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org

npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
**iconshelf.nix:** https://gist.github.com/W-Y-R/4fd6721891fe928127cea89031adee2a
