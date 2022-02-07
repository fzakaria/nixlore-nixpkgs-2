From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 18:05:36 +0000
Message-ID: <157329.rc800923709@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800923709
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +
> +`nixos-rebuild`, like many deployment solutions, calls `switch-to-configuration`
> +which resides in a NixOS system in `$out/bin/switch-to-configuration`. The
> +script is called with the action that is to be performed like `switch`, `test`,
> +`boot`. There is also the `dry-activate` action which does not really perform
> +the actions but rather prints what it would do if you called it with `test`.
> +This feature can be used to check what services would be changed if a
> +configuration is run.

```suggestion
This feature can be used to check what services states would be changed if the
configuration was run.
```
