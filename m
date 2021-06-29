From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Tue, 29 Jun 2021 12:55:40 +0000
Message-ID: <126285.c870574673@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-870574673
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time we had such crashes with calls it was because webRTC was missing. Instead of packaging vanilla the telegram webRTC fork was packaged. Is that still the case?

Also are we building everything as a release and not debug build? The google groups post I linked in the first comment is mentioning that building in release should also fix that issue. Might it be that? Esp with libtgvoip I'm not sure if that flag is enabled
