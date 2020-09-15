From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nm-applet: starts the applet with Appindicator support
Date: Tue, 15 Sep 2020 00:19:09 +0000
Message-ID: <98004.c692385813@nixpkgs.nixlore.dev>
In-Reply-To: <98004@nixpkgs.nixlore.dev>
References: <98004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98004#issuecomment-692385813
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this with pantheon and the session wouldn't start. Though I couldn't reproduce it afterwards, not sure what's going on there. Though, I still think it would be correct to disable there. Could you also turn off `indicator` in `pantheon.nix`?
