From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 18:22:38 +0000
Message-ID: <129432.r701318921@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#pullrequestreview-701318921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not in favor in packaging out-dated kernel drivers in nixpkgs. Kernel modules need a lot of maintenance so the latest version is often necessary. Also this old driver requires applying kernel patches applied to all kernels. SGX also has strict security requirements, which is why I would very much prefer the latest version. I am not aware of version incompatibilities with the later SGX kernel driver. The other components aesmd et all, are fine.
