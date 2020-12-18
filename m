From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Fri, 18 Dec 2020 07:38:30 +0000
Message-ID: <97362.r555226682@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#pullrequestreview-555226682
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the long wait.
I agree this should be moved to power up in order to run as early as possible, but I don't really like the idea of renaming `powerDownCommands` to `preSleepCommands`: it's like sweeping the problem under a rug. I'll look for a way to actually make it run at power down.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
