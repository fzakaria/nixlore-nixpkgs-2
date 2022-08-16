From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix adding xdg-open to PATH
Date: Tue, 16 Aug 2022 16:14:58 +0000
Message-ID: <186982.c1216855946@nixpkgs.nixlore.dev>
In-Reply-To: <186982@nixpkgs.nixlore.dev>
References: <186982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186982#issuecomment-1216855946
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks! That's a good point, I still feel like we should provide a default when you're not specifying a different implementation though. I noticed https://github.com/NixOS/nixpkgs/pull/181171 changes `--prefix` wrapper to `--suffix` wrappers in a bunch of places, would you be ok with that?
