From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fixup, remove skia from store
Date: Sat, 08 Oct 2022 20:41:52 +0000
Message-ID: <194982.c1272394198@nixpkgs.nixlore.dev>
In-Reply-To: <194982@nixpkgs.nixlore.dev>
References: <194982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194982#issuecomment-1272394198
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d  I see, it references source code files paths in the binary itself, and `remove-reference-to` replaces them with eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, so filenames in error messages still preserved
