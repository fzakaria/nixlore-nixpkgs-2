From: "partisani" <partisani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Thu, 17 Oct 2024 16:32:47 +0000
Message-ID: <142695.c2420004997@nixpkgs.nixlore.dev>
In-Reply-To: <142695@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#issuecomment-2420004997
X-GitHub-Login: partisani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Sadly, it does not work and every single time anything changes the font rebuilds~~

EDIT: If you use the derivation described in the `iosevka-muse` repository, then change the `src` value to the `src` of the font (for example: `src = iosevka-homemade.src;`)
