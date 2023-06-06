From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on aarch64-darwin: python311Packages.pylsp-mypy
Date: Tue, 06 Jun 2023 16:16:25 +0000
Message-ID: <235603.c1579071034@nixpkgs.nixlore.dev>
In-Reply-To: <235603@nixpkgs.nixlore.dev>
References: <235603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235603#issuecomment-1579071034
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this and, in my case, it is caused by the `test_dmypy_status_file` test in pylsp-mypy. I do not yet know why.
