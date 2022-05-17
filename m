From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_17: add hardened kernel
Date: Tue, 17 May 2022 15:58:04 +0000
Message-ID: <173185.c1129045740@nixpkgs.nixlore.dev>
In-Reply-To: <173185@nixpkgs.nixlore.dev>
References: <173185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173185#issuecomment-1129045740
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge now and add a backport label because it's a valid fix (and sorry for missing the relevant parts the first time)!

Though I'm wondering why  we still expose hardened in all-packages.nix (I'm actually in favor of it because I really dislike the new structure inside linuxKernels, but we should do it for non-hardened kernels as well IMHO).
