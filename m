From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tilix fails to build due to dmd
Date: Sun, 19 Sep 2021 06:25:06 +0000
Message-ID: <103829.c922422491@nixpkgs.nixlore.dev>
In-Reply-To: <103829@nixpkgs.nixlore.dev>
References: <103829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103829#issuecomment-922422491
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer reproduce this on master. It was probably resolved by https://github.com/NixOS/nixpkgs/pull/115265, which switched the compiler for tilix to ldc from dmd. The dmd package itself is currently failing, but this issue is for tilix.
