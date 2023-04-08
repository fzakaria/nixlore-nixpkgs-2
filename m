From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 13:39:21 +0000
Message-ID: <225277.c1500893908@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500893908
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've recently updated Chromium to M112 (https://github.com/NixOS/nixpkgs/pull/224726) - is that version affected as well?

I'm also running Chromium under Sway via Ozone/Wayland (`--enable-features=UseOzonePlatform --ozone-platform=wayland`) but don't remember any crashes lately (there were definitely some issues in the past though (Ozone/Wayland is still(?) experimental) - e.g. I remember the crashes when repeatedly moving Chromium windows between displays but that was probably a year ago or so and got fixed with the next major release).

I have a gen7 Intel CPU+GPU as well.
