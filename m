From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 23:43:01 +0000
Message-ID: <255208.c1722600273@nixpkgs.nixlore.dev>
In-Reply-To: <255208@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#issuecomment-1722600273
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The makeBinaryWrapper CLI is wrong: it should only take one flag per `--add-flags` argument, so as to allow whitespace. This is different from the makeWrapper CLI, which expects shell expressions so you can always pass quoted strings.
> 
> Nevertheless this change is obviously good.

yes if possible doing that change at the same time as this one will reduce rebuilds
