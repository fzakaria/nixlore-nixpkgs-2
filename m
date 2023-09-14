From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/switch-to-configuration: Mount improvements and a lot more test cases
Date: Thu, 14 Sep 2023 11:10:23 +0000
Message-ID: <254993.rc1325789134@nixpkgs.nixlore.dev>
In-Reply-To: <254993.patch.85c1c30fd9ab@nixpkgs.nixlore.dev>
References: <254993@nixpkgs.nixlore.dev> <254993.patch.85c1c30fd9ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254993#discussion_r1325789134
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -21,8 +21,9 @@ If the action is `switch` or `test`, the currently running system is inspected
>  and the actions to switch to the new system are calculated. This process takes
>  two data sources into account: `/etc/fstab` and the current systemd status.
>  Mounts and swaps are read from `/etc/fstab` and the corresponding actions are
> -generated. If a new mount is added, for example, the proper `.mount` unit is
> -marked to be started. The current systemd state is inspected, the difference
> +generated. If a options of a mount are modified, for example, the proper `.mount`

```suggestion
generated. If the options of a mount are modified, for example, the proper `.mount`
```
