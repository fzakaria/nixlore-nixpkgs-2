From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Fri, 26 Apr 2024 13:46:02 +0000
Message-ID: <229337.c2079430238@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-2079430238
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is seems like use cases where additional packages add functionality to python-lsp-server, such as ruff / black / etc, should be handled in its packing code as optional flags. Then users could easily `.override` as needed.
