From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Sun, 30 Oct 2022 16:25:57 +0000
Message-ID: <198311.r1161160996@nixpkgs.nixlore.dev>
In-Reply-To: <198311@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#pullrequestreview-1161160996
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this better than my approach, and in my testing, [all the builds my version fixed](https://github.com/NixOS/nixpkgs/pull/190796#issuecomment-1293960856) are also fixed by this change.

It's still an open question what to do for rustc on Musl when used outside of Cargo, but that's orthogonal to this change.  For Cargo this is the way to go.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
