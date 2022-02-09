From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-03
Date: Wed, 09 Feb 2022 18:10:40 +0000
Message-ID: <158080.c1034052328@nixpkgs.nixlore.dev>
In-Reply-To: <158080@nixpkgs.nixlore.dev>
References: <158080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158080#issuecomment-1034052328
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi, the gcc12 patch does no longer apply on webkitgtk-2.35.5, seems like it has been upstreamed and the new version has just been committed to the main branch.
> 
> Might need to revert [a74a1f3](https://github.com/NixOS/nixpkgs/commit/a74a1f32517b61107bd28f3b54cd49a6fc8db82c) here on staging-next.

Revert sounds fine. Out of my curiosity: `2.35.5` is not yet in any `nixpkgs` branches, right? How will it get to `nixpkgs`? Via `staging-next` as well?
