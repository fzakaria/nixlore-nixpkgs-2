From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-{web,desktop}: throw an error to use element-web
Date: Mon, 27 Jul 2020 20:46:44 +0000
Message-ID: <93774.c664629604@nixpkgs.nixlore.dev>
In-Reply-To: <93774@nixpkgs.nixlore.dev>
References: <93774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93774#issuecomment-664629604
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I'd like to avoid confusion by people who mistake `riot` with `element`. And in this case, it can be mostly fixed by a single `s/riot/element/g`. The entire application has been rebranded and some feature-flags were removed as those are available by default.

Interesting, I guess you could say a rebrand of an application that includes a name change is just on the fence of being a new application and not being a new application (where silently not being aware of the attribute change doesn't make sense). And I can see that, since `lib.warn` isn't an option (IIRC), `throw` is the next best thing.
With that explanation I can see why this is now needed :+1:  Perhaps expand the commit message slightly to make it more evident? (if you feel like it :grin: ).
