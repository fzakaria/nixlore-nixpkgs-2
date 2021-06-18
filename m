From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Fri, 18 Jun 2021 12:45:36 +0000
Message-ID: <120352.c864012001@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-864012001
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, my bad, only `openvpn2` needs to be wrapped for it to work.

Also this package needs a module for it to work since dbus service files reference the user/group openvpn. 
Maybe something like `programs.openvpn3.enable = true`, I'm not sure how we should do it.
Otherwise it seems to work on my end.
