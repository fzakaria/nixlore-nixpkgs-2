From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 12:13:14 +0000
Message-ID: <93305.c660073800@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-660073800
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should definitely be opt-in.

I will try to do something like [services.nginx.enableSandbox](https://github.com/NixOS/nixpkgs/blob/aed85b727980656cdccb48198a9bc847fab7ce32/nixos/modules/services/web-servers/nginx/default.nix#L466).
