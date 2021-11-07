From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Sun, 07 Nov 2021 19:17:38 +0000
Message-ID: <142282.rc744303266@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r744303266
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
> @@ -0,0 +1,32 @@
> [...]
> +See [systemd doc](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=) for a more detailed explanation.
> +
> +### Secret management {#sec-systemd-secrets}
> +
> +To pass secret data to a systemd service, systemd has the `LoadCredential` mechanism.
> +By passing a file path to systemd, it will make sure that the file is available to the process under a specific path.
> +The load credential attribute takes an id a colon and a file path
> +let's have a look at an [example](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L182)

Maybe a permalink like this `https://github.com/NixOS/nixpkgs/blob/3b0bff383f8e894b1ee7a30b62c8b727a68511df/nixos/modules/services/web-apps/lemmy.nix#L182` is better?
