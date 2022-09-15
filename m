From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish72: init at 7.2.0
Date: Thu, 15 Sep 2022 22:17:54 +0000
Message-ID: <191331.c1248691884@nixpkgs.nixlore.dev>
In-Reply-To: <191331@nixpkgs.nixlore.dev>
References: <191331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191331#issuecomment-1248691884
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True. Then again, we still have the "`varnish60.passthru.tests` actually tests `varnish71`" issue, if we're not really careful.

For this expression I'm not even sure how to best achieve this. Maybe somehow with an overlay?
