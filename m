From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Mon, 22 Mar 2021 10:22:39 +0000
Message-ID: <116724.c803949881@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-803949881
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Since you're bumping qutebrowser version, could you add a `pynacl` dependency for the new `qute-keepassxc` userscript?

That's unfortunate that there is no way to add a userscript dependency without modifying qutebrowser's derivation, but that's another story...
