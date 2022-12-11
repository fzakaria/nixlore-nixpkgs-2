From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Sun, 11 Dec 2022 03:31:45 +0000
Message-ID: <205584.c1345446850@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1345446850
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat 10 Dec 2022, Nick Cao wrote:
> 
> So why are the tests disabled?

My guess is that they are not passing for at least aarch64-darwin, as it still only has tier-2 support upstreat [1]. This was at least the case for #181772, which due to this never was merged.

[1]: https://julialang.org/downloads/#supported_platforms

@wegank: How severe are the test failures currently? Is it still so bad on aarch64-darwin that one can not trust numerical functions at times or has it improved greatly over the last few releases?
