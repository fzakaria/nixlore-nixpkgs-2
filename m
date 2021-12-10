From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: improve docs on how to upgrade
Date: Fri, 10 Dec 2021 21:48:25 +0000
Message-ID: <149013.c991318954@nixpkgs.nixlore.dev>
In-Reply-To: <149013@nixpkgs.nixlore.dev>
References: <149013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149013#issuecomment-991318954
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair.

> Also, there's way too much stuff someone has to take care of on their own:
> 
>     * stopping - if needed - services writing to the database
> 
>     * which datadir to use (you can still override `services.postgresql.dataDir`)

Those are good points, maybe also mention them in the explanation?^^

Not a must though.
