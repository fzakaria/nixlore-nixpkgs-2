From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Fri, 08 Jan 2021 03:20:57 +0000
Message-ID: <108738.r563976154@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#pullrequestreview-563976154
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @mweinelt! I don't actually play WoW (even though I still have it installed :stuck_out_tongue:), but I can still help review this.

Would the game directory selection normally open a GTK / Qt file dialog? You might need to specify some of the environment variables that are normally set in `wrapGAppsHook` or `wrapQtAppsHook`.
