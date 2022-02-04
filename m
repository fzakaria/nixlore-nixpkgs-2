From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] gitlab: 14.6.2 -> 14.6.4
Date: Fri, 04 Feb 2022 00:48:52 +0000
Message-ID: <158068.c1029537251@nixpkgs.nixlore.dev>
In-Reply-To: <158068@nixpkgs.nixlore.dev>
References: <158068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158068#issuecomment-1029537251
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails in yarn install step. Feel free to redo this if I did something wrong.
```
configuring
yarn config v1.22.17
success Set "yarn-offline-mirror" to "/nix/store/lxdicxwnsjs11zadbvrsvi1ng3rpcwxp-offline".
Done in 0.02s.
yarn install v1.22.17
[1/5] Validating package.json...
[2/5] Resolving packages...
error Couldn't find any versions for "dompurify" that matches "2.3.4" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```
