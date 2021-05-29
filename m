From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Sat, 29 May 2021 12:47:16 +0000
Message-ID: <124785.c850827640@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#issuecomment-850827640
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @thatsmydoing I introduced a `wrapRc` argument to make the wrapping of neovim-wunwrapped easier to use but it may have been set to a wrong value when using the legacyWrapper. I've pushed a possible fix. Could you share your config ?
