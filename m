From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Wed, 21 Jul 2021 16:24:03 +0000
Message-ID: <127461.c884321288@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-884321288
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that sound like it's worth a release notes entry? I'm not sure.

There isn't anything backwards incompatible about the module changes, disabling the `firewall-backend` setting (and therefore feature) currently required someone to override NetworkManager's managed configuration file, which while I don't doubt someone might have done, means they wouldn't notice this change at all anyway.

I am a bit concerned whether my use of `mkForce` in the `nftables` module is correct, but no one seems to have raised issue.

Is NetworkManager being updated to latest a "notable" change in this case? If so I can add a note mentioning the version change and referencing their [blog post](https://networkmanager.dev/blog/networkmanager-1-32/). We didn't do it for 21.05, but it would be nice to see effort done around improving release notes.
