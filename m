From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 7.8.0 -> 7.12.0
Date: Fri, 24 Sep 2021 03:18:03 +0000
Message-ID: <139113.c926311785@nixpkgs.nixlore.dev>
In-Reply-To: <139113@nixpkgs.nixlore.dev>
References: <139113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139113#issuecomment-926311785
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ryantm do you have an idea what went wrong while naming the commit/title?

@SuperSandro2000  The genericUpdater updateScript for libsForQt5.mlt needs to be passed the correct attrPath because it defaults to using the pname.
