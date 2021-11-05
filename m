From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Suppress deprecation warnings on darwin
Date: Fri, 05 Nov 2021 02:27:29 +0000
Message-ID: <144623.c961578948@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623#issuecomment-961578948
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those two patches does not apply cleanly on kitty 0.23.1.

I was waiting for beautifulsoup4 on darwin to be fixed, and meanwhile maybe a new kitty release.

Beautifulsoup4 was fixed 2d ago, https://hydra.nixos.org/eval/1718341?filter=beautiful&compare=1718254&full=#tabs-now-succeed , but no new kitty release for now, I'll try to rework the patches in few days.

> @azuwis are you still interested in completing your PR? I think all the pieces to make it work are there. Just fetch the two commits as patches and conditionally pass UserNotifications as an input.
