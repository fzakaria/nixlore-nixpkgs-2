From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst: regression from #142716
Date: Wed, 27 Oct 2021 10:55:55 +0000
Message-ID: <143043.c952797010@nixpkgs.nixlore.dev>
In-Reply-To: <143043@nixpkgs.nixlore.dev>
References: <143043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143043#issuecomment-952797010
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if something like `systemd.user.services.dunst.environment.XDG_CONFIG_DIRS = "";` fixes your problem?
