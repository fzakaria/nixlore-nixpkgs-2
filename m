From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildYarnPackage: init
Date: Sun, 05 Feb 2023 23:58:53 +0000
Message-ID: <210814.c1418302714@nixpkgs.nixlore.dev>
In-Reply-To: <210814@nixpkgs.nixlore.dev>
References: <210814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210814#issuecomment-1418302714
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It removes the warnings

```
++ npm prune --omit dev --no-save --legacy-peer-deps
npm ERR! code EAI_AGAINdealTree buildDeps1ms[0m
npm ERR! syscall getaddrinfo
npm ERR! errno EAI_AGAIN
npm ERR! request to https://gitlab.matrix.org/api/v4/projects/27/packages/npm/@matrix-org/olm/-/@matrix-org/olm-3.2.8.tgz failed, reason: getaddrinfo EAI_AGAIN gitlab.matrix.org
```
