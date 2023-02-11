From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Sat, 11 Feb 2023 12:24:36 +0000
Message-ID: <207641.c1426747199@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1426747199
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, on Heroic, Oblivion has sound (assuming you use a Wine with GStreamer bundled). Even without #215248.
Considering I tried to put every Heroic dependency in Bottles, and tried every Wine version possible without success, I will assume that there is something going on, on Bottles upstream. (It does work with `steam-run`, though...)
Also, I think that Oblivion not working with system Wine without an FHS environment is an issue I should report on nixpkgs.
