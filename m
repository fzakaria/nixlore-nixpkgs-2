From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 08 Oct 2020 08:14:15 +0000
Message-ID: <93450.c705408544@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-705408544
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spidermonkey` was added to `aliases.nix` in 946369adbd53, as an afterthought while deprecating `spidermonkey_38`. As a fix, I suggest you remove `spidermonkey` from `aliases.nix` and instead update the `all-packages.nix` version to `spidermonkey_68`. Its not really your bug and unrelated to this PR, so you can also leave it be if you want. But why not fix it while we're at it.

(CC @mkg20001)
