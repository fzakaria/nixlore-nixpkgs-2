From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium needs new/additional maintainers
Date: Sat, 23 Dec 2023 11:38:46 +0000
Message-ID: <197609.c1868275577@nixpkgs.nixlore.dev>
In-Reply-To: <197609@nixpkgs.nixlore.dev>
References: <197609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197609#issuecomment-1868275577
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @emilylange and @networkException based on https://github.com/NixOS/nixpkgs/pull/275459.

How's the current situation looking? It seems like we could still need additional maintainers/help? Maybe @lorenz and @RaitoBezarius are still interested (they already helped me really well in the past)? I could offer to try to help with reviews / my knowledge from updating Chromium in the past (you could either ping me if necessary or keep me in `meta.maintainers` to always get notified).

I checked that Chromium remained roughly up-to-date while I was gone but didn't check if security updates (basically all Chromium updates) got merged in time (ASAP / < 24-48h as web browsers are super security sensitive/relevant) and if backports (to the stable NixOS release(s)) are working.
Ideally we should have a primary maintainer that follows a release feed (e.g. https://chromereleases.googleblog.com/ - available as Atom or RSS feed and one can probably still filter for "Stable Channel Update for Desktop"; I also subscribed to the release schedule/calendar to prepare for major updates in advance: https://chromiumdash.appspot.com/schedule).

Edit: There's also https://github.com/NixOS/nixpkgs/issues/213862. I opened that issue as an experiment but it proved to be quite useful for me to track and coordinate work and I like that it makes the process a bit more transparent / easier to follow along (everyone interested can simply subscribe to or unsubscribe from the issue at any point and one could link to major/relevant issues/PRs from there). I'd leave it up to you though to determine if you find such an approach helpful or not.
