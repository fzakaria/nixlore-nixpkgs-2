From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 11:19:32 +0000
Message-ID: <120440.c830615934@nixpkgs.nixlore.dev>
In-Reply-To: <120440@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#issuecomment-830615934
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `DevicePolicy=strict` might make sense
> 
> Doesn't work. Radicale definitely needs `/dev/random` or something.

Then you can add that to `DeviceAllow=` :grinning:
