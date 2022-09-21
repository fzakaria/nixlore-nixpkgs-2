From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build tor-browser-bundle-bin: 404
Date: Wed, 21 Sep 2022 01:46:40 +0000
Message-ID: <190045.c1253105377@nixpkgs.nixlore.dev>
In-Reply-To: <190045@nixpkgs.nixlore.dev>
References: <190045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190045#issuecomment-1253105377
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To avoid build failures I suppose you could try re-enabling Hydra caching (if it's still disabled)

Why was it disabled?  Maybe we should insert a comment with the explanation.

Depending on the reason for the disablement, #191492 may or may not eliminate whatever the benefit of disabling it being fetched+cached by Hydra was.
