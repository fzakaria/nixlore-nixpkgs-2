From: "wischli" <wischli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Fri, 31 Mar 2023 05:30:03 +0000
Message-ID: <217232.c1491319021@nixpkgs.nixlore.dev>
In-Reply-To: <217232@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#issuecomment-1491319021
X-GitHub-Login: wischli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wischli can you test #223804?

Unfortunately, the error still persists

```
       > Caused by:
       >   error inheriting `version` from workspace root manifest's `workspace.package.version`
```

This is the relevant feature where we encounter this: https://github.com/centrifuge/centrifuge-chain/pull/1241
One of our dependencies ([Polkadot](https://github.com/paritytech/polkadot)) switched to workspace inheritance.
