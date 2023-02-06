From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wayland: mark as broken on darwin"
Date: Mon, 06 Feb 2023 22:42:11 +0000
Message-ID: <214828.c1419883061@nixpkgs.nixlore.dev>
In-Reply-To: <214828@nixpkgs.nixlore.dev>
References: <214828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214828#issuecomment-1419883061
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with no explanation given and only four hours of opportunity for review.

Yes. @wegank: please write a proper commit message next time (important for any non-trivial changes) and leave more time for reviews. Thanks :)

> almost all packages previously marked as broken transitively by Wayland are now throwing an error on Hydra complaining about the absence of wayland-scanner or any libraries

Not sure if that's true. AFAIK Wayland shouldn't be required on Darwin so those packages might only depend on it due to Nixpkgs dependency inaccuracies. I'm neither using Darwin nor am I interested in Darwin though so I have no idea / didn't look into it.

> Besides, this PR left three hours for review, and that's from 11pm to 2am for me.

IMO that's fine for reverting problematic changes / significant regressions (they can always be re-landed / fixed later if necessary). I'm not sure how significant this regression was but I'd probably merged this PR as soon as CI passed.

Anyway, no hard feelings but as maintainer of the Wayland package I just wanted to share my opinion on this matter as well.
And thanks @alyssais for catching this :)
