From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.1.0 -> 11.2.0
Date: Sun, 24 Oct 2021 08:07:59 +0000
Message-ID: <142684.c950280502@nixpkgs.nixlore.dev>
In-Reply-To: <142684@nixpkgs.nixlore.dev>
References: <142684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142684#issuecomment-950280502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild amount is surprisingly high to me:
```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
  10320 aarch64-darwin
```
but minor gcc updates should be fairly safe wrt. breaking changes.  I'd personally think that going directly for `staging-next` would be OK at this point, but I expect there's no need to hurry.
