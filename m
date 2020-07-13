From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Mon, 13 Jul 2020 21:40:09 +0000
Message-ID: <92936.rc453949414@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453308660@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453308660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453949414
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/yubikey-agent.service b/pkgs/tools/security/yubikey-agent/yubikey-agent.service
> @@ -0,0 +1,35 @@
> +[Unit]

Erp, I assumed this already was able to use sockets passed in from systemd (https://vincent.bernat.ch/en/blog/2018-systemd-golang-socket-activation). I'll remove the `.socket` bits from the PR, thanks!
