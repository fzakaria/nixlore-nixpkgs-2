From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 07:59:49 +0000
Message-ID: <196994.c1286605336@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286605336
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, libreoffice starts just fine with dmenu on my system..

I mistook the `UNIXBASISROOTNAME` for `libreoffice` and not `libreoffice{major}.{minor}` and was thrown off by the `substituteInPlace` call failing. So you're right and this PR should be merged. I just have a small change: AFAIK `libreofficedev` isn't used anymore and should be removed. (This was probably what threw the errors anyway)

Edit: Typos
