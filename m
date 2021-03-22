From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-kernels: 5.11.5 -> 5.11.8
Date: Mon, 22 Mar 2021 11:23:08 +0000
Message-ID: <117107.c803987436@nixpkgs.nixlore.dev>
In-Reply-To: <117107@nixpkgs.nixlore.dev>
References: <117107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117107#issuecomment-803987436
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test it by setting `boot.kernelPackages` to `pkgs.linuxPackges_zen`.  

If you only want to test whether it works at all, build-vm would suffice.
