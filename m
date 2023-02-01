From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: cleaned up iconv dependencies of inputs to synthpop
Date: Wed, 01 Feb 2023 13:55:02 +0000
Message-ID: <212539.c1412097698@nixpkgs.nixlore.dev>
In-Reply-To: <212539@nixpkgs.nixlore.dev>
References: <212539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212539#issuecomment-1412097698
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done - thanks. Yes, you're right about this only being needed for aarch64. Synthpop already built fine on x86 for me too. I didn't dig too deep on the root cause, but something was missing libiconv on aarch64-darwin. With this patch, the library continues to build fine on x86.
