From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 16:48:47 +0000
Message-ID: <157329.rc800854473@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800854473
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +stopped, [systemd.services.\<name\>.stopIfChanged](#opt-systemd.services)
> +cannot be taken into account anymore and the unit is always restarted.
> +
> +The files that can be written to are `/run/nixos/activation-restart-list` and
> +`/run/nixos/activation-reload-list` with their respective counterparts for
> +dry activation being `/run/nixos/dry-activation-restart-list` and
> +`/run/nixos/dry-activation-reload-list`. Units can be written there as newline-
> +separated lists where duplicates are ignored.

```suggestion
`/run/nixos/dry-activation-reload-list`. Those files contain newline-separated
lists of unit names where duplicates are being ignored.
```
