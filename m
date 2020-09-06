From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at <Updating>
Date: Sun, 06 Sep 2020 08:46:16 +0000
Message-ID: <96961.c687728125@nixpkgs.nixlore.dev>
In-Reply-To: <96961@nixpkgs.nixlore.dev>
References: <96961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96961#issuecomment-687728125
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, their updates are rather frequent, so this package should have it's own `./generate.sh` script that will do it all, only for this package. This will reduce the probable merge conflicts of updating it among too many other node packages. I'm converting to draft as the current, newer build fails with:

```
npm ERR! syscall chmod
npm ERR! path /nix/store/2m8cziwx735scqdqs81081z4dwxyxzqi-node_balena-cli-12.14.18/lib/node_modules/balena-cli/bin/balena
npm ERR! errno -2
npm ERR! enoent ENOENT: no such file or directory, chmod '/nix/store/2m8cziwx735scqdqs81081z4dwxyxzqi-node_balena-cli-12.14.18/lib/node_modules/balena-cli/bin/balena'
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent 

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2020-09-06T08_41_48_435Z-debug.log
```
