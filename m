From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Thu, 20 Oct 2022 13:01:15 +0000
Message-ID: <195745.c1285502116@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285502116
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, note that link [has the same match condition](https://gist.github.com/mingderwang/bdf30ead416c9dc0b29710f864c88517#file-letsencrypt-acme-challenge-conf-L20-L23) as present in this PR (and for the same reason as well).

Yes, I was wrong.
They also recommend adding a slash at end of `location`.
