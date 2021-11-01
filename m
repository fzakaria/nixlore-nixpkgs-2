From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix icon loading
Date: Mon, 01 Nov 2021 21:27:07 +0000
Message-ID: <144056.c956631642@nixpkgs.nixlore.dev>
In-Reply-To: <144056@nixpkgs.nixlore.dev>
References: <144056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144056#issuecomment-956631642
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar TBH I have no idea why this works, I was just recommended this and noticed it fixes the issue in practice.

@Artturin This would probably be better if it does fix the issue too, yes. Do you have enough time to do it? If not, we can probably land this as is (as it doesn't even increase the closure size) and work on re-packaging using wrapGAppsHook later.
