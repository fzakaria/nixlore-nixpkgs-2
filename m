From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting XAUTHORITY breaks wrappers
Date: Thu, 04 Apr 2024 13:39:30 +0000
Message-ID: <239054.c2037255438@nixpkgs.nixlore.dev>
In-Reply-To: <239054@nixpkgs.nixlore.dev>
References: <239054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239054#issuecomment-2037255438
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to this discussion, maybe we could grab the XAUTHORITY env variable if it exists and bind that instead?

See: https://wiki.archlinux.org/title/XDG_Base_Directory (scroll down to xorg-xauth)
