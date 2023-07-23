From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Sun, 23 Jul 2023 15:50:18 +0000
Message-ID: <234672.c1646874381@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1646874381
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I called it "stalwart-mail-server".

not to bike-shed too much, but I think "-server" is redundant in this case. Less than 10% of packages in the pkgs/server/ folder have "server" in the package name, and many times it's because that's part of the upstream project name. It's simpler to just use the package's main binary name as the package name in my (relatively new) experience
