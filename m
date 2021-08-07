From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gajim: Add dependency on libappindicator-gtk3
Date: Sat, 07 Aug 2021 02:16:02 +0000
Message-ID: <132908.c894591440@nixpkgs.nixlore.dev>
In-Reply-To: <132908@nixpkgs.nixlore.dev>
References: <132908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132908#issuecomment-894591440
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it likely that this plugin will ever need other libraries? What is the closure size difference?

I don't think it's going to need other dependencies. It seems feature complete to me. It's around additional ~733KiB (96680 bytes for libappindicator-gtk3, and 653936 bytes for libdbusmenu-gtk3 (dependency of libappindicator-gtk3)).

> 
> (I think the current flag name is too long, and also maybe it is simpler to just enable the dependency unconditionally if it is small enough)

Let me know if you would you like that.
