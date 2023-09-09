From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neomutt
Date: Sat, 09 Sep 2023 12:22:21 +0000
Message-ID: <232074.c1712499053@nixpkgs.nixlore.dev>
In-Reply-To: <232074@nixpkgs.nixlore.dev>
References: <232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232074#issuecomment-1712499053
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the failure on `x86_64-darwin` should be a separate bug (and could probably be fixed by putting `memstreamHook` into `nativeBuildInputs`).
