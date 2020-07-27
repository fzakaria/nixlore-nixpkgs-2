From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-{web,desktop}: throw an error to use element-web
Date: Mon, 27 Jul 2020 01:47:46 +0000
Message-ID: <93774.c664077010@nixpkgs.nixlore.dev>
In-Reply-To: <93774@nixpkgs.nixlore.dev>
References: <93774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93774#issuecomment-664077010
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't see why we have any need to make this a `throw`, that only makes sense if there's no equivalent package, and that would be element. tbh, all aliases should be like a `lib.warn` guiding people to use the new option like in `mkRenamedOptionModule`. Plus, these lists are not being reliably cleaned up before release.

I'm inclined to say we shouldn't change anything.
