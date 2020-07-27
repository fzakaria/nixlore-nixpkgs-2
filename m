From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-{web,desktop}: throw an error to use element-web
Date: Mon, 27 Jul 2020 20:42:42 +0000
Message-ID: <93774.c664627821@nixpkgs.nixlore.dev>
In-Reply-To: <93774@nixpkgs.nixlore.dev>
References: <93774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93774#issuecomment-664627821
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> For 20.03, I would say a warn is enough. 

I believe using lib.warn here breaks evaluation. Might have to check the tracker for the previous case of that.
