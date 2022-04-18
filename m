From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 18 Apr 2022 17:55:12 +0000
Message-ID: <161788.c1101607963@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101607963
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: The Installer was good, but installation failed. The hardware config included unfree software (broadcom driver) and the installer has no option to allow unfree software.

Hm, do you think it would be a good idea to enable unfree software by default in this case? Especially since someone using a graphical installer probably won't care as much about that
