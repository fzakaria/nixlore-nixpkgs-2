From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 31 Jan 2022 08:33:48 +0000
Message-ID: <157329.rc795435559@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r795435559
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,67 @@
> [...]
> +There are some snippets NixOS enables by default because disabling them would
> +most likely break you system. This section lists a few of them and what they
> +do:
> +
> +- `binsh` creates `/bin/sh` which points to the runtime shell
> +- `etc` sets up the contents of `/etc`, this includes systemd units and
> +  excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` which are managed by
> +  the `users` snippet

```suggestion
  excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` 9which are managed by
  the `users` snippet).
```
