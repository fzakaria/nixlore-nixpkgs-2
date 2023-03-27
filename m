From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Mon, 27 Mar 2023 20:51:51 +0000
Message-ID: <221656.c1485844881@nixpkgs.nixlore.dev>
In-Reply-To: <221656@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656#issuecomment-1485844881
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #223242 has been merged, you may consider to rebase you branch and apply https://github.com/panicgh/nixpkgs/commit/6ab58ace6c2381b9d842b68543abd064574049ee. It adds libnitrokey, which makes nitropy support e.g. Nitrokey Pro devices (I've tested this with real HW).
