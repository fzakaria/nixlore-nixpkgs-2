From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Sat, 18 Dec 2021 13:39:41 +0000
Message-ID: <148396.c997203955@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-997203955
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: FYI, I see cachix regressing here on `*-darwin`: https://hydra.nixos.org/job/nixpkgs/staging-next/cachix.x86_64-darwin

EDIT: the errors above look like they could be avoided by `-Wno-error=foo`.  Note that the default compiler got major update in there.
