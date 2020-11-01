From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pip: make reproducible
Date: Sun, 01 Nov 2020 09:39:16 +0000
Message-ID: <102222.c720054312@nixpkgs.nixlore.dev>
In-Reply-To: <102222@nixpkgs.nixlore.dev>
References: <102222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102222#issuecomment-720054312
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we upstream this? pip should respect SOURCE_DATE_EPOCH

This patch is a hack. While the patch is for reproducibility, `SOURCE_DATE_EPOCH` has nothing to do with it, and is solely used here to indicate "we want it reproducible". For that reason the previous patch had `NIX_PIP_INSTALL_TMPDIR`.
