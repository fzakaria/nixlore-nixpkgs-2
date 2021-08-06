From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.855 -> 1.10.3.933
Date: Fri, 06 Aug 2021 18:49:08 +0000
Message-ID: <131960.c894452780@nixpkgs.nixlore.dev>
In-Reply-To: <131960@nixpkgs.nixlore.dev>
References: <131960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131960#issuecomment-894452780
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I appreciate how responsive you are and how fast you are with the updates, but I think it would be better to take more time to check them

One question, did this actually broke something or it is only this new `-T` flag that isn't working :thinking: ?

Because if it is the second case, I don't think what I did was wrong. Bumping a package without covering all the use cases is pretty common on nixpkgs.

But if it is the first case, I think we need more testing for this package. Because this would be the same if the auto-update bot updated this package (it doesn't work in this case because the package is not hosted in GitHub, but the point still is valid).
