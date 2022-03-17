From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{unstable,staging}: 7.2 -> 7.4,vkd3d: 1.2 -> 1.3
Date: Thu, 17 Mar 2022 18:20:22 +0000
Message-ID: <164621.c1071181570@nixpkgs.nixlore.dev>
In-Reply-To: <164621@nixpkgs.nixlore.dev>
References: <164621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164621#issuecomment-1071181570
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` build is taking quite a while on my machine, so if someone has enough firepower, please try to have a go.

~With this PR wine-staging will now be behind wine-stable, but my cursory check on how that can be updated went unfruitful as there is no tag/tar as we are currently querying.~ I got it wrong. 7.4 is still the development version according to announcement.

Also the number of wine packages is staggering in Nixpkgs, so I have chosen to conservatively update what I could reason about.

After nearly 2 years, I still consider myself a noob at Nix and Nixpkgs, so corrections welcome.
