From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: Fix missing X11 libraries for Wayland build
Date: Tue, 19 Sep 2023 01:46:47 +0000
Message-ID: <255835.c1724710528@nixpkgs.nixlore.dev>
In-Reply-To: <255835@nixpkgs.nixlore.dev>
References: <255835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255835#issuecomment-1724710528
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode that's a good idea, a simple toggle is better than broken heuristics, I don't have a mac so I can't test any new logic, I did consider that the darwin builds provided their own x11 libraries which would maybe explain it, I'll try rewrite the logic later if including xorg based x11 libraries isn't going to break x11 support on darwin.
