From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Mon, 17 Jul 2023 08:30:24 +0000
Message-ID: <243374.c1637598090@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1637598090
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion @marsam!
I included your patch and rebuilt (this was against 9c705787cbb1721d4c1c5e46b04beff54a10ecd3)

```
$ node
Welcome to Node.js v18.16.1.
Type ".help" for more information.
> process.versions.openssl
'3.0.9+quic'
> process.versions.uv
'1.45.0'
```

However it crashes in exactly the same way as before.
