From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: mark insecure versions (3,4,5) and require explicit version of electron in packages
Date: Thu, 09 Jul 2020 19:47:50 +0000
Message-ID: <89758.c656317560@nixpkgs.nixlore.dev>
In-Reply-To: <89758@nixpkgs.nixlore.dev>
References: <89758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89758#issuecomment-656317560
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this approach, for whatever reason electron packages indeed aren't sufficiently tested (sometimes not at all, other times the issue is not immediately obvious).

Conflict is hopefully minor :).


Out of curiosity--if packaged applications find using specific versions of electron useful/necessary,
what uses (out-of-tree?) might there be for a generic electron alias that points to latest?
Makes sense to have it regardless, I think, for backwards-compat reasons but curious if there's more than that :).

(see also fun situation with LLVM versions ^_^)
