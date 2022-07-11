From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update fcitx5 and its plugins
Date: Mon, 11 Jul 2022 13:38:57 +0000
Message-ID: <180244.c1180422765@nixpkgs.nixlore.dev>
In-Reply-To: <180244@nixpkgs.nixlore.dev>
References: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244#issuecomment-1180422765
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I check the diff of configtool from 5.0.13 to 5.0.14. It adds two new dependencies: KF5IconThemes and KF5Plasma.

So they must be added in the buildInputs as well. @xrelkd

[A patch is here](https://paste.sr.ht/~vonfry/83a2837f5a88c585aba86405d1ca30850991bc57). You can use `git am` to apply and rebase.
You can add `Co-authored-by: Vonfry <mail@vonfry.name>`  into the last line of the commit message to mention me.

And you should update *libime* to *1.0.14* as well which is discussed above.
