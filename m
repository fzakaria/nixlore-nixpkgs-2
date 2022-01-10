From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: Support building from Git checkouts
Date: Mon, 10 Jan 2022 16:31:05 +0000
Message-ID: <154129.c1009067217@nixpkgs.nixlore.dev>
In-Reply-To: <154129@nixpkgs.nixlore.dev>
References: <154129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154129#issuecomment-1009067217
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yodl` requires `icmake`, which seems to require some non-trivial stuff to fix on darwin too. I started going down the rabbit hole just now but I think it'd be easier to just disable documentation on darwin for now...
