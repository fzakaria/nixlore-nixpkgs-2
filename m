From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent doesn't see python
Date: Thu, 19 Nov 2020 17:38:43 +0000
Message-ID: <104221.c730530367@nixpkgs.nixlore.dev>
In-Reply-To: <104221@nixpkgs.nixlore.dev>
References: <104221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104221#issuecomment-730530367
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be proper - NixOS has the same situation with runtime deps that all other distros, and me mentioning that Nix does not have the feature - is not fair request.

Because it is for example not understandable, if qBittorrent would suddenly install Python into env - it would clash with the Python installed by the user, and it may happen that user deliberately chosen to use particular Python systemwide. Or some people never use the search engines and never need Python supplied, moreover to PATH.

Of course, we can hack everything and hack upstream projects to use hard links instead of PATH resolution - but that would resolve into huge Nixpkgs social status problems in the Open Source community, and so here Nixpkgs need to comply with upstreams to move forward with them.

And so, because this situation is the same as in other Linux distros - the runtime detection always works this way - so that application always notifies on something being needed for some additional functionality - since that is the default in systems - it is the application responsibility to indicate that, so it always works in NixOS just as in all other distros/systems.
