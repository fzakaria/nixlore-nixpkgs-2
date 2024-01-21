From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sun, 21 Jan 2024 16:45:43 +0000
Message-ID: <256946.c1902691842@nixpkgs.nixlore.dev>
In-Reply-To: <256946@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#issuecomment-1902691842
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `qtscript` requires the same version of `qtbase` as itself, which doesn't exist, as `qtscript` is a few-version numbers ahead.
I used `qtscript` when packaging other packages, but this wasn't a problem... weird...
I added an override to qtscript for faking its own version.
