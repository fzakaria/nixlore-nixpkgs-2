From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: Allow to use Python plugins
Date: Mon, 26 Oct 2020 15:48:44 +0000
Message-ID: <101571.c716637968@nixpkgs.nixlore.dev>
In-Reply-To: <101571@nixpkgs.nixlore.dev>
References: <101571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101571#issuecomment-716637968
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and ran on NixOS;
Successfully tested a couple of plugins!

Thanks @Mic92 :)

However, I encountered two new problems:
  * Plugins requiring extra Python libraries don't work (for example [angrcutter](https://github.com/yossizap/angrcutter));
  * Can't have several plugins at the same time (opened radareorg/cutter#2457 about that - ~might be a Nix-specific problem though...~ [it's a bug in Pyside](https://github.com/radareorg/cutter/issues/2457#issuecomment-716744050)).
