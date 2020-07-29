From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add the ability to optionally use NSS 3.44
Date: Wed, 29 Jul 2020 08:31:54 +0000
Message-ID: <94101.c665520088@nixpkgs.nixlore.dev>
In-Reply-To: <94101@nixpkgs.nixlore.dev>
References: <94101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94101#issuecomment-665520088
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok with this solution as a quick workaround but it would be better to figure out why webengine can't handle nss >3.44.
I couldn't find a QTBUG, so maybe it's a problem in Nixpkgs...

EDIT. Actually, it could simply be our Qt version is too old for this nss version, right? I should checkout @petabyteboy's PR for Qt 5.14
