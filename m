From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Sat, 09 Jan 2021 15:25:35 +0000
Message-ID: <108725.c757314545@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-757314545
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if adding an option is the right thing to do. `pkgs` already contains a number of kernel patches as packages. It looks like it's possible to create such a package and instruct the user in `meta.longDescription` to add it to `boot.kernelPatch`.

I have no strong opinion on the question, I'm just raising the idea.
