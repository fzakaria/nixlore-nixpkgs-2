From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Tue, 18 Jul 2023 10:42:56 +0000
Message-ID: <235203.c1639981512@nixpkgs.nixlore.dev>
In-Reply-To: <235203@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#issuecomment-1639981512
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @vcunat, `texinfoFull` sounds like a better idea. Would you mind adding an option to the `texinfo` derivation, something like `epubSupport ? false` and then exposing `texinfoFull` with it set in `all-packages.nix`?
