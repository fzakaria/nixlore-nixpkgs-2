From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: remove
Date: Sun, 17 Sep 2023 23:58:51 +0000
Message-ID: <255419.c1722604206@nixpkgs.nixlore.dev>
In-Reply-To: <255419@nixpkgs.nixlore.dev>
References: <255419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255419#issuecomment-1722604206
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> following the train of logic of ignoring code usage and only worrying about code age and maintenance we should remove almost every single `Xorg` package

Except Xorg was updated less than a month ago:
https://www.x.org/releases/individual/

> this PR is solely redundant. we don't need to decide what people should be using so aggressively

I thought on the side of Nixpkgs maintenance. We are using patches over the tip of master, after all.

> 
> neofetch works and a lot of people will instinctively put it in their configs, a throw saying "um actually you shouldn't" will just be a thorn in their boot

That's a good argument. I will close this, then.
