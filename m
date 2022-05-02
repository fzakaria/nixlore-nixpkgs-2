From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 02 May 2022 02:35:11 +0000
Message-ID: <161788.c1114441972@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114441972
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left network-manager in by default for No Desktop installations, since it allows for easy wifi configuration and automatic wired connection. Either way, if someone wanted the most minimal setup I think it'd make more sense for them to use a minimal ISO instead. Other than that all the previous issues are fixed, and the No Desktop option no longer installs `cups` or `pipewire`
