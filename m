From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Fri, 29 Dec 2023 14:29:59 +0000
Message-ID: <245005.c1872132319@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1872132319
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold on, just hit this:
> 
> ```
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: monado.service: Main process exited, code=exited, status=255/EXCEPTION
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: monado.service: Failed with result 'exit-code'.
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: monado.service: Start request repeated too quickly.
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: monado.service: Failed with result 'exit-code'.
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: Failed to start Monado XR runtime service module.
> Dec 18 20:45:28 HEPHAISTOS systemd[2711]: monado.socket: Failed with result 'service-start-limit-hit'.
> ```
> 
> The socket should probably be configured to get back up in this case.

I am not sure how to reproduce this
