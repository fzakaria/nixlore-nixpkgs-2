From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.14.2 -> 5.15.0
Date: Sat, 05 Sep 2020 08:36:00 +0000
Message-ID: <96619.c687572580@nixpkgs.nixlore.dev>
In-Reply-To: <96619@nixpkgs.nixlore.dev>
References: <96619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96619#issuecomment-687572580
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace We actually need to revert to Qt 5.12 in stable. Plasma 5.18 doesn't support Qt 5.14, and Plasma 5.19 is only supported until October (and isn't merged anyway).

I don't think we should stick with LTS versions of Plasma if that means we can't upgrade Qt.  AFAICT [Plasma LTS releases only come around once every 1.5 years](https://community.kde.org/Schedules/Plasma_5), so we would only be able to upgrade Qt every 1.5 years either.

If maintaining non-LTS versions (5.19) of Plasma is infeasible, could we instead override the Qt version only for Plasma and keep the system version at 5.15?

BTW, did you run into any other build errors with 5.15 aside from Plasma?
