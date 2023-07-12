From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: json-encoded variables viable in unit and manage script
Date: Wed, 12 Jul 2023 16:01:53 +0000
Message-ID: <243084.c1632809268@nixpkgs.nixlore.dev>
In-Reply-To: <243084@nixpkgs.nixlore.dev>
References: <243084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243084#issuecomment-1632809268
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a regression, this was once the [intended behavior](https://github.com/NixOS/nixpkgs/pull/44086/commits/0231273a5768fe587f5980581c93e097b030c7b0#r244418591) that got broken for the service env when the module was updated to paperless-ngx.
The code now makes it clear that var contents should be exported verbatim. A regression from this is unlikely.
Yes, in principle we could test this, but I think it's too trivial. (Weak preference.)
