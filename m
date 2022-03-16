From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Wed, 16 Mar 2022 18:48:29 +0000
Message-ID: <160980.c1069466719@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069466719
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I don't have a strong opinion really. Maybe wait for @lovesegfault's opinion.

I'm happy to do it either way. One argument for your proposal is that, maybe Librewolf will fall behind and require a different version of rustc or whatever else goes into the scope. It would be easier to handle this case. And we might want to optimize for this, since we don't want to delay Firefox updates if Librewolf lags.

If we do it with the rework, perhaps Thunderbird should also use the `buildFirefox` function.
