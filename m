From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Sat, 08 Oct 2022 19:52:02 +0000
Message-ID: <195126.c1272387261@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1272387261
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should state, this is not a problem with the PR, as without it, `caffe-7.18` simply crashes with the error of missing the `libunwind.so.8` library.

Further info on the machine is that it runs an `nvidia` gpu.
