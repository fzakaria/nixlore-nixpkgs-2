From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-03
Date: Wed, 09 Feb 2022 18:00:26 +0000
Message-ID: <158080.c1034042966@nixpkgs.nixlore.dev>
In-Reply-To: <158080@nixpkgs.nixlore.dev>
References: <158080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158080#issuecomment-1034042966
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi, the gcc12 patch does no longer apply on webkitgtk-2.34.5, seems like it has been upstreamed and the new version has just been committed to the main branch.

Might need to revert a74a1f32517b61107bd28f3b54cd49a6fc8db82c here on staging-next.

Edit: Meant 2.34.5 not 2.35.5
