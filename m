From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim: add indent-blankline-nvim
Date: Sun, 17 Jan 2021 16:12:57 +0000
Message-ID: <109641.c761836825@nixpkgs.nixlore.dev>
In-Reply-To: <109641@nixpkgs.nixlore.dev>
References: <109641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109641#issuecomment-761836825
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> builder for '/nix/store/1mnx827z825psljsbdcgfn0370pnz0x8-maple.drv' failed with exit code 1; last 10 log lines:
> 
>   ERROR: cargoSha256 is out of date
> 
>   Cargo.lock is not the same in maple-vendor.tar.gz
> 
>   To fix the issue:
>   1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
>   2. Build the derivation and wait for it to fail with a hash mismatch
>   3. Copy the 'got: sha256:' value back into the cargoSha256 field
> ```

resolved
