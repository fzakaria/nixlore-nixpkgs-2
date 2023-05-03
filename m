From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Wed, 03 May 2023 22:07:21 +0000
Message-ID: <229337.c1533814271@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-1533814271
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-lsp-jsonrpc` is not a plugin/extension/addon per se but I guess that it would be treated like one. Not sure, if `pylsb` would work without it, though. 

For a nice user experience it would preferably to follow the way we do it with `pytest` or `flake8` if that make sense.
