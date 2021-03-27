From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sat, 27 Mar 2021 20:02:55 +0000
Message-ID: <115368.c808794763@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-808794763
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda do you mean in the app when ran on your desktop?

Almost all of the kirigami-based apps I packaged (PR coming soon) had an issue like that, where on my desktop it has a half-broken look, missing icons, widgets sometimes weird, but it's just fine on the actual plasma mobile session.

I haven't tested yet, but I assume it may be a configuration type thing derived from environment variables. Try some from [`kwinwrapper`](https://invent.kde.org/plasma/plasma-phone-components/-/blob/master/bin/kwinwrapper.in). I'm thinking those about QtQuick, theme or platform...
