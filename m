From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FAAC: unfreeRedistributable -> lgpl2
Date: Mon, 11 Apr 2022 12:43:29 +0000
Message-ID: <168260.c1095004019@nixpkgs.nixlore.dev>
In-Reply-To: <168260@nixpkgs.nixlore.dev>
References: <168260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168260#issuecomment-1095004019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes), the commit message should start with the attribute that it affects. So something like:

> faac: Change license to LGPL
>
> Patents making it non-redistributable expired in 2017.

Furthermore `lgpl2` is unclear, please use `lgpl2Plus` or `lgpl2Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
