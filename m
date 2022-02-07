From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 17:23:33 +0000
Message-ID: <157329.rc800887331@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800887331
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -0,0 +1,57 @@
> [...]
> +  - If the reload flag is not set, some more flags decide if the unit is
> +    skipped. These flags are `X-RestartIfChanged` in the `[Service]` section
> +    (exposed via
> +    [systemd.services.\<name\>.restartIfChanged](#opt-systemd.services)),
> +    `RefuseManualStop` in the `[Unit]` section, and `X-OnlyManualStart` in the
> +    `[Unit]` section.
> +
> +  - The rest of the behaviour is decided whether the unit has `X-StopIfChanged`

```suggestion
  - The rest of the behavior is decided whether the unit has `X-StopIfChanged`
```
