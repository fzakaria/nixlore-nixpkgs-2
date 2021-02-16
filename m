From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver is not ready for Linux 5.9
Date: Tue, 16 Feb 2021 12:46:45 +0000
Message-ID: <101259.c779814498@nixpkgs.nixlore.dev>
In-Reply-To: <101259@nixpkgs.nixlore.dev>
References: <101259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101259#issuecomment-779814498
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent 2 hours debugging this in nixpkgs-20.09. nvidia-uvm won't load with `Unknown symbol radix_tree_preloads (err -2)` in dmesg. The workaround is to use linux 5.4.

Search keywords: `CUDA driver version is insufficient for CUDA runtime version` `cudaGetDeviceCount returned 999` `cudaGetDeviceCount returned 35`
