From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Thu, 24 Aug 2023 14:18:56 +0000
Message-ID: <245844.c1691774417@nixpkgs.nixlore.dev>
In-Reply-To: <245844@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#issuecomment-1691774417
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks fine. Have you checked if it can cross compile to aarch64?

Yes `nix-build -A pkgsCross.aarch64-multiplatform.hexbinhex` did work for me.
