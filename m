From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Tue, 15 Feb 2022 07:48:33 +0000
Message-ID: <160051.c1039955886@nixpkgs.nixlore.dev>
In-Reply-To: <160051@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1039955886
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failure on aarch64-darwin: http://ix.io/3PEf
> 
> ```
> ...
> checking size of size_t... configure: error: in `/private/tmp/nix-build-guile-3.0.8.drv-0/guile-3.0.8':
> configure: error: cannot compute sizeof (size_t)
> See `config.log' for more details
> ```

Can you extract `config.log`? I tried to build `guile_3_0` on clang-linux and it seemed to configure successfully here.
