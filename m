From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Tue, 22 Nov 2022 21:32:14 +0000
Message-ID: <202208.c1324261140@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1324261140
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds successfully for me on aarch64-linux but on nixos x86_64 I get

```
error: hash mismatch in fixed-output derivation '/nix/store/ip8xmb506splaj4m39jhf9wy7hg1r3wc-source.drv':
         specified: sha256-Bglo2W5m0uat3FAvy6ydfiqTGmiK/V/GCU9e8tmgBNI=
            got:    sha256-CnAvV8BbuApTxMlbcaZYATmgXBxW6jNQFzFIqfsx7QU=
```
