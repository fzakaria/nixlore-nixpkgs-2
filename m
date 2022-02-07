From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 18:08:35 +0000
Message-ID: <157329.rc800925913@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800925913
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +`1`, `/nix/store` is synced to disk.
> +
> +If the action is `switch` or `test`, the currently running system is inspected
> +and the actions to switch to the new system are calculated. This process takes
> +two data sources into account: `/etc/fstab` and the current systemd status.
> +Mounts and swaps are read from `/etc/fstab` and the corresponding actions are
> +generated. If a new mount is added, for example, the proper `.mount` unit is
> +marked to be started. The current systemd state is inspected and the difference

```suggestion
marked to be started. The current systemd state is inspected, the difference
```
