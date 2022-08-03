From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Wed, 03 Aug 2022 09:53:20 +0000
Message-ID: <184826.c1203733669@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1203733669
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we _actually_ care, the taint flag has been there for a while, they're just making it louder. Maybe we should add our own `nixos` taint flag? Either way, I'd just go upstream with this and see what they think - after all, the taint flags are there for their convenience.
