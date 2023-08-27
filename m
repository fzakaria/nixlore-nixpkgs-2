From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Sun, 27 Aug 2023 22:32:33 +0000
Message-ID: <251795.c1694777844@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1694777844
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested, works great. Just make sure to have the package `wineWowPackages.stable` or similar installed. Requires `wine` to be in $PATH.

"It is also recommended to use Wine Staging with Vinegar, as it contains patches such as Esync that can provide a noticeable performance boost; set the environment variable WINEESYNC=1, additionally if your Wine build is TKG or is patched with Fsync, you can use the environment variable WINEFSYNC=1 to enable it."
https://vinegarhq.github.io/Home/faq.html
So maybe wine staging?
