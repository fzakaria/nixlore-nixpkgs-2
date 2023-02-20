From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Mon, 20 Feb 2023 09:41:48 +0000
Message-ID: <205463.c1436638694@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1436638694
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the workaround. I incorporated it and now TBB runs even after restarts!
I would suggest to accept this PR as it is with the workaround, so that TBB can be updated and is usable again. If later a better approach can be found, it can be changed/improved then.

When you're testing it, note: 12.0.3 resets the NoScript configuration. Better export it in the previous version and import it in 12.0.3. Otherwise all your nice custom NoScript settings are lost (BTDT). See also [Warning for NoScript users](https://blog.torproject.org/new-release-tor-browser-1203/).
