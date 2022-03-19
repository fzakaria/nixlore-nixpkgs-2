From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: improve how the commandline flags are generated
Date: Sat, 19 Mar 2022 12:47:48 +0000
Message-ID: <164846.c1073003974@nixpkgs.nixlore.dev>
In-Reply-To: <164846@nixpkgs.nixlore.dev>
References: <164846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164846#issuecomment-1073003974
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion, I didn't know about `utils.escapeSystemdExecArgs`. Strangely, the only place, where it appears in Nixpkgs is in some documentation, the definition itself and in a test. IPFS is the first actual NixOS module to use this function.
