From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 16:14:40 +0000
Message-ID: <161521.c1048952176@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#issuecomment-1048952176
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador Desktop mode sounds like something that should go under `programs.pgadmin4`, but I'm not sure how much configuration (if any) it requires. To me it seems like mostly adding pgadmin4 to systemPackages.

Edit: or maybe should even go into home-manager, as it would likely be something specific to each user.
