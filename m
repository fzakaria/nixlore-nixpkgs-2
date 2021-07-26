From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Mon, 26 Jul 2021 19:21:15 +0000
Message-ID: <131255.c886963455@nixpkgs.nixlore.dev>
In-Reply-To: <131255@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#issuecomment-886963455
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I did not need to create /var/lib/nitter or an user/group.

Note that even service with `DynamicUsers` set to `true` can have state in `/var/lib/servicename`: set `StateDirectory=nitter`.
