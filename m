From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxpanel: fix build by switching to gdk-pixbuf-xlib
Date: Wed, 09 Sep 2020 23:15:41 +0000
Message-ID: <97608.r485464087@nixpkgs.nixlore.dev>
In-Reply-To: <97608@nixpkgs.nixlore.dev>
References: <97608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97608#pullrequestreview-485464087
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like we need gdk-pixbuf and gdk-pixbuf-xlib https://github.com/lxde/lxpanel/blob/69e1bdbfba252b03a699321dfb312c52a8bd44fa/plugins/launchtaskbar.c#L70.
You didn't notice this becasue xlib propagates gdk-pixbuf. Can you add it back to `buildInputs`?
