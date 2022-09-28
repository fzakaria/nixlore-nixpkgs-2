From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Wed, 28 Sep 2022 09:35:52 +0000
Message-ID: <192659.c1260646574@nixpkgs.nixlore.dev>
In-Reply-To: <192659@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#issuecomment-1260646574
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `UseOzonePlatform` is now enabled by default on recent enough electron releases. This PR seems fine, but I think having this for all electron apps would be better - e.g. 1password and Slack would probably benefit from having this too.
