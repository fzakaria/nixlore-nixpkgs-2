From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 12:34:14 +0000
Message-ID: <121113.c830062824@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-830062824
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that is why I am so puzzled by the evaluation error. The zfs kernel modules are not the only ones marked broken (e.g. [rtl8723bs](https://github.com/NixOS/nixpkgs/blob/2e27fa876d450c5f39e592d126ba62f119871e6a/pkgs/os-specific/linux/rtl8723bs/default.nix#L38)), yet the others don't trigger evaluation errors.
