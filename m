From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Sat, 18 Mar 2023 09:08:15 +0000
Message-ID: <221363.rc1140974373@nixpkgs.nixlore.dev>
In-Reply-To: <221363.patch.c95e1ee6c2d8@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev> <221363.patch.c95e1ee6c2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#discussion_r1140974373
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
> @@ -352,3 +352,19 @@ systemd-tmpfiles --create
> [...]
> +
> +
> +## Delay renewing certificates until time synchronization is finished {#module-security-acme-timesync}
> +
> +If your machine doesn't have a correct date set at boot the certificate renewal
> +might fail.
> +You can fix this issue by configuring the acme services to wait until systemd-timesyncd
> +is finished synchronizing the time.

```suggestion
finishes synchronizing the time.
```
