From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Fri, 23 Dec 2022 16:12:33 +0000
Message-ID: <201917.c1364083893@nixpkgs.nixlore.dev>
In-Reply-To: <201917@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#issuecomment-1364083893
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-update infrastructure seems to have been loaded above its capacity for some time now. There aren't any logs yet indicating that Wine has been attempted recently. https://github.com/nix-community/infra/pull/341 might help with this but that was only merged six days ago.

There's also a manual update of (stable) Wine that hasn't been reviewed yet: https://github.com/NixOS/nixpkgs/pull/201315
