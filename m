From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute* should fail when `--replace` fails
Date: Fri, 11 Aug 2023 18:53:06 +0000
Message-ID: <248565.c1675225033@nixpkgs.nixlore.dev>
In-Reply-To: <248565@nixpkgs.nixlore.dev>
References: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565#issuecomment-1675225033
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a lot less painful if we'd introduce a new flag or a new function.
I'll note that I don't like some of its variations/behavior either:
- https://github.com/NixOS/nixpkgs/issues/237216

I wouldn't be opposed to a new function, clean slate, encourage good practices.
