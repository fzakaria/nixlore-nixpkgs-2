From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Mon, 16 May 2022 17:23:55 +0000
Message-ID: <172749.c1127937591@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1127937591
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

So modify `default.nix` to override `makeWrapper` for each lua invocation? Is this because you want to caller to be able to `.override` without looking at the package?

If I do make this change I assume you want the same thing for `wrapper.nix` which means I would need to change `interpreters.nix` to pass the `makeWrapper` through in the passthrough section as well.
