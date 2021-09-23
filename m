From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connection settings in Plasma's settings application is not working
Date: Thu, 23 Sep 2021 19:32:35 +0000
Message-ID: <135551.c926096048@nixpkgs.nixlore.dev>
In-Reply-To: <135551@nixpkgs.nixlore.dev>
References: <135551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135551#issuecomment-926096048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have home-manager for that. A solution would be to change the cache location from ~/.cache to $XDG_RUNTIME_DIR.
