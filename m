From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 18:31:04 +0000
Message-ID: <112764.c777699061@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-777699061
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More specifically to this PR: this PR should also update the `cargoSha256` of every existing derivation that uses `buildRustPackage`, right?

Yes, thanks for highlighting - I'll update the PR accordingly.  :+1: 

> Out-of-tree users might get also unhappy because their packages break and checksums are incompatible between unstable and stable, so we need to do this carefully.

I was chatting with @grahamc about this and we weren't exactly sure what you meant - @Mic92 what specific/extra steps would you recommend? Thanks!
