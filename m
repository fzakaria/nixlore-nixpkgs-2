From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Fri, 15 Jan 2021 11:57:09 +0000
Message-ID: <109383.c760899972@nixpkgs.nixlore.dev>
In-Reply-To: <109383@nixpkgs.nixlore.dev>
References: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383#issuecomment-760899972
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know that HP_INI_SCAN_DIR can have multiple directories, but if that's the case, prefixing it in `makeWrapper` is fine.

I mean, we also do that for many other env vars such as `PATH`, `LD_LIBRARY_PATH` etc.
