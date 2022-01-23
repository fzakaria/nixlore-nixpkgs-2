From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The unique option `system.build.installBootLoader' is defined multiple times.
Date: Sun, 23 Jan 2022 22:08:59 +0000
Message-ID: <156373.c1019577194@nixpkgs.nixlore.dev>
In-Reply-To: <156373@nixpkgs.nixlore.dev>
References: <156373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156373#issuecomment-1019577194
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case grub was winning. Generally the "last" definition wins because of the way `types.attrs.merge` is implemented, and you can see the order from your error message.
