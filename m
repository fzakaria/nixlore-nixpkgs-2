From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 02 May 2022 20:53:21 +0000
Message-ID: <161788.c1115356408@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1115356408
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a really good point for that use case and we should discuss it in another issue with hopefully more people. The other use case where it might not be wanted or needed, a server or VPS, might not use this graphical image.

Is it possible to use Calamares with a TUI and without mouse? I have not found anything useful in a quick search.

Also the use case of the manual install (you are supposed to change the config.) vs. this installer (you can't change the config., yet), is quiet different, which speaks against my point to remove it.

I asked for a review of the patches in chat yesterday, but no one showed up, so i think we can merge after that change and see what issues come up in beta.
