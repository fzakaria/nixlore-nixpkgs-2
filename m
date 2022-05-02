From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 02 May 2022 15:23:54 +0000
Message-ID: <169201.c1115031069@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1115031069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, we really might need to switch to WPE according to https://bugs.webkit.org/show_bug.cgi?id=238513, not using is not really tested upstream any more.

Unfortunately, we have reverted that in https://github.com/NixOS/nixpkgs/pull/110738.

cc @matthewbauer
