From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: add build options
Date: Thu, 25 Nov 2021 21:17:25 +0000
Message-ID: <147190.c979472593@nixpkgs.nixlore.dev>
In-Reply-To: <147190@nixpkgs.nixlore.dev>
References: <147190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147190#issuecomment-979472593
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't put `ENABLE_QT_TRANSLATION` because I didn't know what dependency it needed.
I should have just taken a look at Yuzu.

Also, I put another overkill assert.
Maybe I should just set `enableQtTranslation` to false if `enableQt` is false.
