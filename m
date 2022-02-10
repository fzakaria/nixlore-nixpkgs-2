From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Thu, 10 Feb 2022 15:47:06 +0000
Message-ID: <158716.c1035077109@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1035077109
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem I've found is that in a multi-monitor setup, disconnecting one monitor makes something go into a weird state where when the monitor is reconnected there are multiple separate instances of the wallpaper handler and they all show the wallpaper on the same monitor, others being just black. Still, it's an improvement over simply crashing the whole session.
