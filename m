From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 16:01:35 +0000
Message-ID: <145752.c968090882@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968090882
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: https://github.com/python/mypy/pull/10183/files

It seems `typed_ast` is only used for Python 2 code. So I don't think `typed_ast` will cause issues.

Edit: actually I probably understood it wrong, I think it is used both in Python 2 and <3.8. But AFAIK we mostly maintain Python 3.8/3.9 in tree right now, so it still shouldn't be a big issue.
