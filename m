From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Mon, 19 Sep 2022 00:24:55 +0000
Message-ID: <190493.c1250422328@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250422328
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My best guess is if you configured both servers at roughly the same time you might have run into account creation rate limits from LE on the failed one. Alas, this is not the first time we've had an inexplicable failure scenario in the acme module that we just had to add checks to cover 😅  don't worry about digging into it too much, hopefully the new check for a key file will suffice 🤞
