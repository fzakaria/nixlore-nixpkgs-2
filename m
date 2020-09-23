From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't enable modules for excludePackages
Date: Wed, 23 Sep 2020 01:50:56 +0000
Message-ID: <98510.c697073974@nixpkgs.nixlore.dev>
In-Reply-To: <98510@nixpkgs.nixlore.dev>
References: <98510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98510#issuecomment-697073974
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it actually belongs in gnome3 module since that is what enables it, and the program modules should probably be independent of gnome3, and some people might use them separately. I don't think anyone is relying on the silent ignoring of `excludePackages` that will get left without a program they had been using, so I think it belongs here.
