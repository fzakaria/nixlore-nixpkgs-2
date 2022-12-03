From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: remove the need for qualifications
Date: Sat, 03 Dec 2022 10:09:39 +0000
Message-ID: <203779.r1203449023@nixpkgs.nixlore.dev>
In-Reply-To: <203779@nixpkgs.nixlore.dev>
References: <203779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203779#pullrequestreview-1203449023
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
Thank you for improving this module, looks like a good tweak to me. I checked the meta.priority handling which is fine.
Do you know if it's possible to prioritize the firejail wrapped binary over a binary which is installed via home-manager? Because the librewolf module in home-manager installs the browser too which unfortunately has a higher priority than the firejail wrapper :(

Reviewed-by: onny <onny@users.noreply.github.com>
