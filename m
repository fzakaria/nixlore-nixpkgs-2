From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Tue, 23 Mar 2021 20:44:16 +0000
Message-ID: <116724.c805239453@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-805239453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a script that runs early that calls git in order to create a header file which now fails without a proper repository?

I spent some time trying to test this theory. It seems git is indeed needed (ie. build fails if git is replaced by a stub command), but I couldn't figure how or where is used.

> @rnhmjoj Since you're bumping qutebrowser version, could you add a pynacl dependency for the new qute-keepassxc userscript?

Done. I tried running the script and it seems to work.
