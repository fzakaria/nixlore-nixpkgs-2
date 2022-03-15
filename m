From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Tue, 15 Mar 2022 11:06:23 +0000
Message-ID: <161366.c1067854485@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1067854485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Some tests fail.  We don't have it in a jobset for `staging-next`, but to me it looks the same as on `staging`: https://hydra.nixos.org/eval/1748773#tabs-still-fail  (at least for `nixosTests.containers-ip`)
  These would become channel blockers, surely, so we should resolve them before merging.

EDIT: I tested this wrongly.  On a more reliable machine I'm **not** getting an error on `staging-next` yet but later on `staging`.
