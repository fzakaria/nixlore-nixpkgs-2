From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: fix huge closure size by removing PostScript docs
Date: Wed, 05 Jul 2023 13:31:12 +0000
Message-ID: <241686.c1621765750@nixpkgs.nixlore.dev>
In-Reply-To: <241686@nixpkgs.nixlore.dev>
References: <241686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241686#issuecomment-1621765750
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That -f would probably be needed on darwin, where the docs build is disabled completely

that makes sense.

>  Or should I wrap that postInstall into lib.optionalString docSupport and remove -f?

yeah maybe that is a better approach.
