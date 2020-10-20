From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git error: No space left on device
Date: Tue, 20 Oct 2020 12:12:11 +0000
Message-ID: <101140.c712805381@nixpkgs.nixlore.dev>
In-Reply-To: <101140@nixpkgs.nixlore.dev>
References: <101140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101140#issuecomment-712805381
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround seems to be specifying `--builder` and `--out ./foo`, which makes it clone into the current directory instead of under /run/user/1000. I'm not sure what else it changes, but it does solve my particular issue, so I don't mind if people want to close this issue.

EDIT: except then it doesn't output the json, which is what I needed.
