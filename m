From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 16:46:11 +0000
Message-ID: <225401.c1589678309@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589678309
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the solution here is number 2. It also has a simple command, `composer validate`, to prove the requirement as well. Thank you.

> We should also open an issue in https://github.com/composer/composer and ask them more information. Is the documentation wrong or the Validate command's logic ?

Now that is a great question. As it seems strange to say "only libraries" in the docs, but then have `composer validate` require them regardless.
