From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Sun, 11 Feb 2024 00:48:02 +0000
Message-ID: <229235.c1937374836@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1937374836
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, setting this flag to `1` allows cage to start despite no mouse or keyboard being connected.

From a user perspective, I have to say it is a bit wild that the default behavior is to fail. But I admit that I am not familiar with the history of this flag so maybe there is a perfectly reasonable explanation for why it works like that? I couldn't find any FWIW.
