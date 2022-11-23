From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Wed, 23 Nov 2022 23:04:41 +0000
Message-ID: <202208.c1325751822@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1325751822
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds successfully for me on aarch64-linux but on nixos x86_64 I get
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/ip8xmb506splaj4m39jhf9wy7hg1r3wc-source.drv':
>          specified: sha256-Bglo2W5m0uat3FAvy6ydfiqTGmiK/V/GCU9e8tmgBNI=
>             got:    sha256-CnAvV8BbuApTxMlbcaZYATmgXBxW6jNQFzFIqfsx7QU=
> ```

That's odd, nix-prefetch-git seems to agree with your hash, but my nix build doesn't, and the source derivation in my build is definitely 2.4.3 too. I'll see if I can work out what's going on.
