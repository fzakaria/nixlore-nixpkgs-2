From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Fri, 17 Sep 2021 23:41:48 +0000
Message-ID: <137929.c922135772@nixpkgs.nixlore.dev>
In-Reply-To: <137929@nixpkgs.nixlore.dev>
References: <137929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929#issuecomment-922135772
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please run this through shellcheck

So after giving this a go, it seems to be a bit too pendantic on shell escape rules. It wants me to escape regions, for example, but I think this would break word splitting when making an array no?
