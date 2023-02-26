From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.5.0 -> 0.6.0
Date: Sun, 26 Feb 2023 12:22:42 +0000
Message-ID: <218022.r1314659924@nixpkgs.nixlore.dev>
In-Reply-To: <218022@nixpkgs.nixlore.dev>
References: <218022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218022#pullrequestreview-1314659924
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The companion plugin also should be updated (the companion is in the nextclouds plugins thing see here as example for 24.X https://github.com/NixOS/nixpkgs/blob/7d530fdb9957f83882a0d1a78b76fd5be70199df/pkgs/servers/nextcloud/packages/24.json#L132)  
If someone would use the declarative way to install the plugin (like the test is doing, if active), it will fail to activate with the following error:

`nextcloud-notify_push-post-start[1533457]: 🗴 push server (version 0.6.0) is not the same version as the app (version 0.5.2).`

As my system is still on an older channel, i am testing that with manual patches and have the plugin installed via the nextcloud way, after patching the said plugin to 0.6.0, it works fine.
