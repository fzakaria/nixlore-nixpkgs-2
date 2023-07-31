From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skhd: 0.3.5 -> 0.3.9
Date: Mon, 31 Jul 2023 08:19:31 +0000
Message-ID: <246285.c1657895668@nixpkgs.nixlore.dev>
In-Reply-To: <246285@nixpkgs.nixlore.dev>
References: <246285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246285#issuecomment-1657895668
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build on `x86_64-darwin` is failing. Could it be a missing `libiconv` in `nativeBuildInputs` ?
