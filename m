From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 1014 -> 1088
Date: Thu, 14 Jul 2022 20:58:10 +0000
Message-ID: <181458.c1184890768@nixpkgs.nixlore.dev>
In-Reply-To: <181458@nixpkgs.nixlore.dev>
References: <181458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181458#issuecomment-1184890768
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not updating the compatibility list. I assumed the update script would take care of everything and did not check it again.

> I had the idea to update these packages a few days ago as well and noticed this problem too, I've already reported it to pineapple devs.

Thanks! Though I don’t know how much they can do about this, since this error comes from upstream yuzu.

> Maybe we could add `-Wno-conversion` to `cmakeFlags` to fix it in the meantime?

That is an option. We could also apply a patch that adds an explicit cast, which is less likely to be left in there once upstream implements it, because it breaks the build.
