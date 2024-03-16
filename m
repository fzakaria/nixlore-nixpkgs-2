From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 16 Mar 2024 15:35:58 +0000
Message-ID: <216245.c2002022952@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2002022952
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still experiencing the issue mentioned above... I am also failing to find any info about `attribute 'intune'`... Does anyone here have any guesses at what this could be?

So I think I know what the issue is: This PR builds on unstable, and therefore somewhere refers to `intune` which is only available on unstable. Though I am running NixOS stable, so my system gets confused by the `intune` config thingy as it isn't aware of its existence...

Do you happen to have any ideas on how to work around this?
