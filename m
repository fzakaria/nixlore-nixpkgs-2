From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-luarocks-packages script changes fetch url
Date: Mon, 15 Jun 2020 22:14:33 +0000
Message-ID: <90532.c644417604@nixpkgs.nixlore.dev>
In-Reply-To: <90532@nixpkgs.nixlore.dev>
References: <90532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90532#issuecomment-644417604
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> answering quickly but the doc #55302 got updated recently. the change to use mirror:/// is normal. When adding or updating a module, use `git add -p` to just add what you want.
> `Also the luv derivation stops working on my system.` that's too vague. You may want to check out the tracker too for related issues.

Thanks for the quick reply. You're right, my description on luv stop working was too vague, as I don't use it particularly or didn't intended to update it I didn't put too much attention to it. 

~~Would then be ok for me too add the package I want to the `csv` and just commit the relevant diff on the `generated-packages` so it doesn't impact other packages?~~

EDIT: That's exactly what you proposed.
