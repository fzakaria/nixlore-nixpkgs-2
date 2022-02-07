From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 16:37:51 +0000
Message-ID: <157329.rc800844100@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800844100
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +};
> +```
> +
> +This example creates an activation script snippet that is run after the `etc`
> +snippet. The special variable `supportsDryActivation` can be set so the snippet
> +is also run when `nixos-rebuild dry-activate` is run. To differentiate between
> +real and dry activation, the `$NIXOS_ACTION` environment variable can be
> +inspected which should be `dry-activate` when a dry activation is done.

```suggestion
read and should be set to `dry-activate` when a dry activation is
performed.
```
