From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Mon, 11 Apr 2022 16:23:04 +0000
Message-ID: <167785.c1095268280@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1095268280
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is quite something:
When Firefox is started from my Emacs, it works perfectly well (and has a different resolution, as-if it were a different version), but if I run Firefox from my shell I need to update the configuration as shown [here](https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094071798). That being said, I did not have any tab issue, but instead no extensions were working properly. 

Maybe there is some environment issue as well, however, considering the problem is supposed to be in the glibc used by Firefox, I don't understand what explains the difference of behavior. It might be worth mentioning that Firefox launched from the gnome-control-center is *not* behaving well either.
