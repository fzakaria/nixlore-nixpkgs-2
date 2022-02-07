From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Mon, 07 Feb 2022 11:24:05 +0000
Message-ID: <158461.c1031358844@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1031358844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I always interpreted `meta.mainProgram` as "mainprogram is different from pname, please use this instead". This would suggest a package like `hello` should still set `meta.mainProgram = hello`, is that correct?

When `mainProgram` is set, we also know that there is a prominent single program, which is not something you can infer from `pname`. Hence, setting `mainProgram` improves our data quality, so that's a good thing.

I should also note that `exe` isn't mandatory, thanks to laziness.
