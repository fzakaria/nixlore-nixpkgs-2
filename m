From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: init at 0.8.0
Date: Sat, 02 Sep 2023 10:21:55 +0000
Message-ID: <252778.c1703790673@nixpkgs.nixlore.dev>
In-Reply-To: <252778@nixpkgs.nixlore.dev>
References: <252778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252778#issuecomment-1703790673
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because this is how it's mostly done everywhere in `nixpkgs`.

For sure but not for every phpPackages.

> I would rather ask: "what is the practical reason to nest every single software depending on `php` under `php.packages` ?"

Well I think it is a PHP related development tool, so I like the fact that it is under the `php.packages` scope but indeed, is this really necessary. I think it's not up to me to decide and there are too many aspects that I am not able to see to produce a viable opinion :sweat_smile:
