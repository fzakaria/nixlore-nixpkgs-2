From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Sun, 22 Jan 2023 14:19:20 +0000
Message-ID: <211867.c1399501708@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1399501708
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error:
> 
> ```
> SCI environment variable not defined.
> ```

So the `libtinfo.so.5` error is gone. Could you test `nix build "github:NixOS/nixpkgs?ref=pull/211867/head#scilab-bin"`, and then check which binaries under `result/bin` run?
