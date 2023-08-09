From: "Freakmiko" <Freakmiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy Caddy Config broken (does not serve static files)
Date: Wed, 09 Aug 2023 15:12:19 +0000
Message-ID: <247978.c1671600502@nixpkgs.nixlore.dev>
In-Reply-To: <247978@nixpkgs.nixlore.dev>
References: <247978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247978#issuecomment-1671600502
X-GitHub-Login: Freakmiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very well versed with caddy config so I don't know if this can be handled in a better way. It looks like `handle_path` can only handle a single argument and thus multiple paths like this don't work unless you copy the whole block again.
