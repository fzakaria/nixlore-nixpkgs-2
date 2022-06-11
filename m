From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Sat, 11 Jun 2022 11:24:42 +0000
Message-ID: <176253.c1152902725@nixpkgs.nixlore.dev>
In-Reply-To: <176253@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#issuecomment-1152902725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `glibcLocales` is over 200 MB due to containing **all** locales. That's way too heavy for this use case, I believe. With `.override { allLocales = false; }` we'd still get the locale we need with just around 3 MB.

We should reverse that default IMO. Most users are fine with C.UTF-8 plus their set locale and maybe en_US.UTF-8.
