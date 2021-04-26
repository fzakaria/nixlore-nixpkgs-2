From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Mon, 26 Apr 2021 05:51:43 +0000
Message-ID: <120297.c826524765@nixpkgs.nixlore.dev>
In-Reply-To: <120297@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#issuecomment-826524765
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The (self-hosted) Unifi Video is EOL. What is the idea on continued support here?
> 
> https://community.ui.com/questions/UniFi-Video-Products-End-of-Life-Announcement/dc529d39-0e58-43cc-96f0-8f0eed0d002c?page=5

I run unifi-video on my home network, and once I had it working on NixOS I wanted to share that effort for anyone else who wants to overstay their welcome on unifi-video. Ubiquiti is not providing any self-hostable replacements, their upgrade is a proprietary black box running "Unifi Protect". It's possible (though very unlikely) that they will release a .deb of Unifi Protect, which would be the upgrade path for unifi-video if that were to happen. The EOL announcement came somewhat out of left field and many are not happy with it (see the hundreds of replies in the forum post you linked), and I know plenty of home users who are still running unifi-video because it's the only turnkey self-hosted solution for Ubiquiti cameras. Those people are comfortable running EOL software on their home network until they can move to an alternative, so I figured they can run it on NixOS now if they like.

Are there any sort of security promises NixOS makes regarding packaged software?  I do see other EOL packages like Python2  in nixpkgs despite being EOL since January 2020. Should there be some type of tag or warning for software that is known to be EOL? Or is nixpkgs more of an AUR style where you install at your own risk? And if so, are you guys cool with that or are you trying to move to a more "official" and "supported" package repository?
