From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: fix build
Date: Mon, 03 Apr 2023 13:51:10 +0000
Message-ID: <224385.c1494360336@nixpkgs.nixlore.dev>
In-Reply-To: <224385@nixpkgs.nixlore.dev>
References: <224385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224385#issuecomment-1494360336
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank you could use `overridePythonAttrs` to use the old format.

I mean, if you want `python3Packages.django-crispy-forms` to always points to the latest version (which I don't see the need for), it's much more robust to create a `python3Packages.django-crispy-forms_1_14` than to override a bunch of stuff that might need changes every time an upgrade is done.
