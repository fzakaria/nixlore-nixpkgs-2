From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: fix `checkMetaRecursively` option
Date: Sun, 09 Oct 2022 17:08:18 +0000
Message-ID: <195120.c1272586130@nixpkgs.nixlore.dev>
In-Reply-To: <195120@nixpkgs.nixlore.dev>
References: <195120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195120#issuecomment-1272586130
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up this fix thanks to @piegamesde's [suggestion](https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272515995) - this just makes `available` an unchecked/extra meta key handled like any other now.
