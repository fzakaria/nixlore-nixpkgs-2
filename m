From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 04:51:11 +0000
Message-ID: <125600.c855183251@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855183251
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On 5.10 without kernel CONFIG_ANDROID options, anbox-application-manager window stays open for a minute, then exits.
> 
> Yes, that's to be expected. Nothing we can do if the kernel options are not enabled. They are features Anbox and Android uses.

Right, I was not sure what you meant by
> Validate how it acts on 5.5+ when the kernel is configured "incorrectly"

So I just tested just to make sure it crashes correctly when the options aren't enabled :)
