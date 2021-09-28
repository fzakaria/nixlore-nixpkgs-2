From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: add libpcap to library path
Date: Tue, 28 Sep 2021 18:21:33 +0000
Message-ID: <139787.c929510981@nixpkgs.nixlore.dev>
In-Reply-To: <139787@nixpkgs.nixlore.dev>
References: <139787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139787#issuecomment-929510981
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the "cleanest" way of doing this might be to add this to the rpath of `.melonDS-wrapped`. I can't find a way of doing this that isn't a pain though (i.e. recreating the entire rpath instead of just prepending) and this program is already wrapped anyway so I think this is good.
