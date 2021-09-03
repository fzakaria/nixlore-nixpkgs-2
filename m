From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 2.9.3 -> 3.0.1
Date: Fri, 03 Sep 2021 08:48:50 +0000
Message-ID: <136442.c912372514@nixpkgs.nixlore.dev>
In-Reply-To: <136442@nixpkgs.nixlore.dev>
References: <136442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136442#issuecomment-912372514
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tdesktop changed the method of loading gtk & webkit2gtk since 2.8.12, but I don't see any changes in the derivation, can you check whether gtk integration and webkit2gtk features are really working? gtk integration can be checked by changing gtk-decoration-layout property or by enabling auto-night mode and setting some gtk theme with `-dark` in the name. webkit2gtk can be checked with `@ShopBot` (by getting an `/invoice` and checking the Webview check, choosing payment method should open a webview window).
