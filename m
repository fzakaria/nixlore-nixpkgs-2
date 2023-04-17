From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 17 Apr 2023 00:56:41 +0000
Message-ID: <202114.c1510547401@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1510547401
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @veprbl, I'm reading through those linked issues. Interesting that the ROOT 6.28 PR also removed those LLVM patches you mentioned earlier in the thread. I don't think I've seen any messages about duplicate symbols.

Anyway, it works now! I followed that rabbit hole until I found https://github.com/conda-forge/cling-feedstock/commit/f42b723d69bb8f88429c85fdfdff1a55460e92b9 and applied the same fix here.

Strangely, the same fix seems to have been applied to Cling already (or at least the version of Cling that lives in ROOT): https://github.com/Axel-Naumann/root/commit/655d22df2e5613801c300a1ebf9cef967bf288a0
