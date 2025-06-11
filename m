From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Wed, 11 Jun 2025 03:14:49 +0000
Message-ID: <197885.c2961120778@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2961120778
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, not sure why rocm_bandwidth_test marked as "not needed", but I actually need it while trying to fix ROCm peer-to-peer PCI communication issues, so it's pretty useful tool. So I added the package for myself and also open a PR here:

https://github.com/NixOS/nixpkgs/pull/415742
