From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: replace substituteInPlace to patch
Date: Fri, 26 Jun 2020 09:28:38 +0000
Message-ID: <90339.c650084501@nixpkgs.nixlore.dev>
In-Reply-To: <90339@nixpkgs.nixlore.dev>
References: <90339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90339#issuecomment-650084501
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I have with this change is that your patch could potentially miss something if the patched files change in the future, though maybe `php` simply wouldn't compile in that case?

Currently there is no error, just warning. I think the current heavy handed substitute approach is better as it requires no manual maintaining... does anyone else have an opinion on that?
