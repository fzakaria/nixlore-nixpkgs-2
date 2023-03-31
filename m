From: "FireSpike0" <FireSpike0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Korganizer can't add calendars
Date: Fri, 31 Mar 2023 12:04:02 +0000
Message-ID: <190671.c1491825308@nixpkgs.nixlore.dev>
In-Reply-To: <190671@nixpkgs.nixlore.dev>
References: <190671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190671#issuecomment-1491825308
X-GitHub-Login: FireSpike0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you (explicitly) installed `libsForQt5.korganizer`, `libsForQt5.akonadi`, `libsForQt5.kdepim-runtime` (which provides the agents besides Knut)? It seems to me that `libsForQt5.kdepim-runtime` is not a dependency of `libsForQt5.korganizer` which creates this issue. But being self new to NixOS I'm not quite sure (nor I know whether this is intended for some reasons). But at least there should be some documentation explaining this situation because there is none at the moment which is very frustrating for newbies.
By the way, the same holds for `libsForQt5.kaddressbook` and probably some other applications within this set.
