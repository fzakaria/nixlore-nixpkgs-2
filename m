From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 10:08:53 +0000
Message-ID: <121668.c832571552@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832571552
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, situation is explained in:
https://github.com/haskell-nix/hnix/issues/921#issuecomment-832556733

In short:
> It was done deliberately, because some instances were upstreamed to `ref-tf`, so to not have clashing instances and to get notification when `ref-tf` would do the relese - the bounds were put such.
