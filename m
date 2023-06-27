From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: default to 1.8.2
Date: Tue, 27 Jun 2023 04:23:54 +0000
Message-ID: <227860.c1608773869@nixpkgs.nixlore.dev>
In-Reply-To: <227860@nixpkgs.nixlore.dev>
References: <227860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227860#issuecomment-1608773869
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do it that we way should also remove the `boost1xx` aliases. Having `boost18x` point to 1.82, but `boost` to 1.81 would be confusing.

CC @hjones2199 as maintainer.
CC @wegank, who got rid of a lot of old  versions recently.
