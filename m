From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix a display-manager race condition
Date: Mon, 09 Aug 2021 14:09:21 +0000
Message-ID: <133204.c895255866@nixpkgs.nixlore.dev>
In-Reply-To: <133204@nixpkgs.nixlore.dev>
References: <133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133204#issuecomment-895255866
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you try just adding `systemd-user-sessions.service`?

`systemd-user-sessions.service` definitely seems like a good idea, if I remember correctly `/run/nologin` was also part of the problem in the SDDM logs. Because this issue only popped up sporadically for me, I'll rebuild some of the affected boxes with that suggestion and see what happens over a couple reboots.
