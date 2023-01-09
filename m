From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Mon, 09 Jan 2023 17:22:44 +0000
Message-ID: <208363.c1375985148@nixpkgs.nixlore.dev>
In-Reply-To: <208363@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#issuecomment-1375985148
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ENCRYPT_METHOD` should to be kept in sync with pam:

https://github.com/shadow-maint/shadow/blob/1d936c968a213319eff46e78284c9dd45d6c79dd/etc/login.defs#L334-L335

See:

https://github.com/NixOS/nixpkgs/blob/b3a1a8050f59bd94dc00685593014b2108cb842d/nixos/modules/security/pam.nix#L608
