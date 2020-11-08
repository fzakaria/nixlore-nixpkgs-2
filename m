From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 08 Nov 2020 00:23:53 +0000
Message-ID: <100255.c723513151@nixpkgs.nixlore.dev>
In-Reply-To: <100255@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#issuecomment-723513151
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also try adding to `fail2ban` service this variant - `services.openssh.logLevel = mkDefault "VERBOSE";`

@Izorkin Nice idea, I implemented that.

I'll wait another half-a-month in case more feedback arrives, after that I'll probably merge it.
