From: "Abdiramen" <Abdiramen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.0.0 -> 1.0.1
Date: Wed, 13 Sep 2023 05:29:54 +0000
Message-ID: <254873.c1716972772@nixpkgs.nixlore.dev>
In-Reply-To: <254873@nixpkgs.nixlore.dev>
References: <254873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254873#issuecomment-1716972772
X-GitHub-Login: Abdiramen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hash is wrong except for x86_64-linux.
> 
> 
> 
> ```
> 
> trying https://github.com/oven-sh/bun/releases/download/bun-v1.0.1/bun-linux-aarch64.zip
> 
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> 
>                                  Dload  Upload   Total   Spent    Left  Speed
> 
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> 
> 100 31.6M  100 31.6M    0     0  60.7M      0 --:--:-- --:--:-- --:--:-- 60.7M
> 
> error: hash mismatch in fixed-output derivation '/nix/store/594h35lm38xi4wfzbc9g2rjx9p6vvxh9-bun-linux-aarch64.zip.drv':
> 
>          specified: sha256-e9YRMyBev3rLDEGJVp5LfTVa8kfHAuBKY0k7a2EDkmw=
> 
>             got:    sha256-EEcKoaaC0KnaAfUqd5QNYpTeArY3ia38l5dkZCooZuw=
> 
> error: 1 dependencies of derivation '/nix/store/0w3axpwj0hlvcmad1j6x16w6s1r3sqnw-bun-1.0.1.drv' failed to build
> 
> ```

Hmmm, strange, i'm not sure why i'm getting the wrong hash. I'll dig into this in the morning. Thanks for the review!
