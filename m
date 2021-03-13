From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.12.1
Date: Sat, 13 Mar 2021 00:33:09 +0000
Message-ID: <116017.c797831361@nixpkgs.nixlore.dev>
In-Reply-To: <116017@nixpkgs.nixlore.dev>
References: <116017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116017#issuecomment-797831361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really sure what it's due to. Here is the error i get
> 
> ```
> error: --- Error --- nix-daemon
> output '/nix/store/3j0j0i9n8dqi8pj8zn73mc62708rakj5-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
>   /nix/store/qvv2xw5da22lfgbj1zq4hhvh286i74f7-brotli-1.0.9-lib
> ```
> 
> It looks like a darwin specific thing.

Fixed by https://github.com/NixOS/nixpkgs/pull/115498
