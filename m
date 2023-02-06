From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex-tidy: init at 1.8.5
Date: Mon, 06 Feb 2023 12:53:56 +0000
Message-ID: <213590.c1419034746@nixpkgs.nixlore.dev>
In-Reply-To: <213590@nixpkgs.nixlore.dev>
References: <213590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1419034746
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it looks like there was no reason. Sorry, thought this was in a different PR.

@NickCao Sorry for the adhoc-ness of this all, but for the future, `buildNpmPackage` is very much preferred when possible. I assume the docs misled the author into thinking that nodePackages should be used, since that comment doesn't say anything about a reason. 😰
