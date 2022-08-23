From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache module can't do ip-based VirtualHosts
Date: Tue, 23 Aug 2022 21:01:30 +0000
Message-ID: <187645.c1224882597@nixpkgs.nixlore.dev>
In-Reply-To: <187645@nixpkgs.nixlore.dev>
References: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645#issuecomment-1224882597
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thought I don't see a better solution than your proposal to add an optional `services.httpd.listen` option which can override the default.

Maybe someone can come to with some reasonable logic to pick better defaults... but I don't use `apache` that much anymore, so I'm out.
