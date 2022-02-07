From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 17:39:42 +0000
Message-ID: <157329.rc800901693@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800901693
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +
> +`nixos-rebuild switch` is one of the more common tasks under NixOS. This
> +chapter explains some of the things that are happening when doing this to make
> +it easier for new module developers to configure their units and to make it
> +easier for administrators who are curious what is happening and why.
> +
> +`nixos-rebuild`, like many deployment solutions, calls `switch-to-configuration`
> +which resides in a NixOS system in `$out/bin/switch-to-configuration`. The

```suggestion
which resides in a NixOS system at `$out/bin/switch-to-configuration`. The
```
