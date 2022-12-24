From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Sat, 24 Dec 2022 05:10:44 +0000
Message-ID: <207453.rc1056740044@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056740044
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      Logging daemon that reads event messages coming from the Netfilter
> +            connection tracking, the Netfilter packet logging subsystem and from the
> +            Netfilter accounting subsystem. You have to enable support for connection
> +            tracking event delivery; ctnetlink and the NFLOG target in your Linux
> +            kernel 2.6.x or load their respective modules. The deprecated ULOG target
> +            (which has been superseded by NFLOG) is also supported.
> +
> +            The received messages can be logged into files or into a mySQL, sqlite3

```suggestion
            The received messages can be logged into files or into a MySQL, SQLite 3
```
