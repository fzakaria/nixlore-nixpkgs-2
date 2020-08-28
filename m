From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 12:06:18 +0000
Message-ID: <96534.c682488804@nixpkgs.nixlore.dev>
In-Reply-To: <96534@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534#issuecomment-682488804
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just noise in the build output of `buildGoPackage`, it would only be useful for 2 packages in total.

Two packages we are aware of. The issue I see that this silently breaks cross-compilation.
Have a look at https://github.com/NixOS/nixpkgs/pull/96538
It does not significantly increase the complexity of `buildGoModule`/`buildGoPackage`.
