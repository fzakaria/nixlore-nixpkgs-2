From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i7z: 0.27.3 -> 0.27.4
Date: Wed, 17 Nov 2021 13:47:28 +0000
Message-ID: <145431.r808607928@nixpkgs.nixlore.dev>
In-Reply-To: <145431@nixpkgs.nixlore.dev>
References: <145431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145431#pullrequestreview-808607928
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/DimitryAndric/i7z/compare/v0.27.3...v0.27.4

> - Use kldload's -n flag, so it will not complain if the module is already loaded.
> - Globally replace 'heirarchy' with 'hierarchy'.
> - Ensure i7z builds with -fcommon, e.g. with clang 11 or gcc 10 and later.

builds on x86_64-linux, all patches are still needed.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
