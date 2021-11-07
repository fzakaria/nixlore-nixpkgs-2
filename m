From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: remove wine dependency
Date: Sun, 07 Nov 2021 11:32:39 +0000
Message-ID: <144881.r799527219@nixpkgs.nixlore.dev>
In-Reply-To: <144881@nixpkgs.nixlore.dev>
References: <144881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144881#pullrequestreview-799527219
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This will make winetricks less reproducible, but being reproducible makes no sense in this case. In fact, it's even problematic if winetricks wine is 32bit only and your wine is a WoW version.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
