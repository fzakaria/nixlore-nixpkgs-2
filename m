From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 12:18:17 +0000
Message-ID: <93305.c660075820@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-660075820
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try to do something like [services.nginx.enableSandbox](https://github.com/NixOS/nixpkgs/blob/aed85b727980656cdccb48198a9bc847fab7ce32/nixos/modules/services/web-servers/nginx/default.nix#L466).

@Mic92 given `enableSandbox` was meant as a temporary measure and enough time has passed with no negative reports can we please remove it now?

@tnias I'm not in favor of module randomly adding `enableSandbox` with no consistency at all. Please see my thoughts on the matter [here](https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449915484). I think @flokli articulated the issue very well with this comment:
> Sandboxing is not a boolean, but something very fuzzy.
