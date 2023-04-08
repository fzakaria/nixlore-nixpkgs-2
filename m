From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dapr-cli: 1.8.1 -> 1.10.0
Date: Sat, 08 Apr 2023 02:31:04 +0000
Message-ID: <223934.c1500767392@nixpkgs.nixlore.dev>
In-Reply-To: <223934@nixpkgs.nixlore.dev>
References: <223934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223934#issuecomment-1500767392
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, we are getting a hash mismatch on darwin:
```
error: hash mismatch in fixed-output derivation '/nix/store/iwpld0n5fjy78j244iyipylypzhcfz06-dapr-cli-1.10.0-go-modules.drv':
         specified: sha256-8xRU/CJMP39U/sXug17ck5cHPz5ujFU/XKpGnEq93tg=
            got:    sha256-KVpWylgIho21o6b7F0XI5iUWCg8MEkhUkp5yIcUjUww=
```
Try `proxyVendor`?
