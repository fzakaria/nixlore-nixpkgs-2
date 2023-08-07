From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Mon, 07 Aug 2023 18:22:00 +0000
Message-ID: <244409.c1668380728@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1668380728
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems consistent with my discoveries in the other thread, it seems like MuseScore is having trouble when it tries to render something using the Noto Sans font for some reason.

Edit: could this actually be an issue that's caused by the bundled freetype being somehow incompatible with NixOS? That could make some sense, since it seems the flag's removal was only included in 4.1.0: https://github.com/musescore/MuseScore/commit/ca0de7c8563dccd0adcf4afe0c4518cb4ca3e35c.
