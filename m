From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `imports` preprocessing function
Date: Tue, 18 Oct 2022 15:42:00 +0000
Message-ID: <196584.c1282602545@nixpkgs.nixlore.dev>
In-Reply-To: <196584@nixpkgs.nixlore.dev>
References: <196584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196584#issuecomment-1282602545
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just `imports = map lib.getDefaultNixosModuleIfFlakeExceptThisFunctionNameShouldBeShorter [ foo bar baz ]`?
