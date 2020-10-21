From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.10.2 -> 2.10.4 (CVE-2020-15999)
Date: Wed, 21 Oct 2020 22:56:23 +0000
Message-ID: <101199.c713926374@nixpkgs.nixlore.dev>
In-Reply-To: <101199@nixpkgs.nixlore.dev>
References: <101199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101199#issuecomment-713926374
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qutebrowser dev [says](https://lists.schokokeks.org/pipermail/qutebrowser/2020-October/000813.html) that CVE-2020-15999 is already exploited in the wild. As there seems to be no patch available, I backported the bump:
`nixos-20.09` a583a60bec7b57cebb3bf378c24c9fdad936334d
`nixos-20.03` 3f8fd69df2fc517d8d774b501a20e8562f4d480b

Please shout at me if you think this was a bad idea.
