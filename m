From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/doc: convert Chapter 49, 50, 51, 52, 53, 54 to CommonMark
Date: Sat, 03 Jul 2021 13:17:54 +0000
Message-ID: <129083.rc663364518@nixpkgs.nixlore.dev>
In-Reply-To: <129083.patch.b69b26c1a11e@nixpkgs.nixlore.dev>
References: <129083@nixpkgs.nixlore.dev> <129083.patch.b69b26c1a11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129083#discussion_r663364518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
> @@ -0,0 +1,121 @@
> [...]
> +
> +The command `systemctl` is the main way to interact with `systemd`. The
> +following paragraphs demonstrate ways to interact with any OS running
> +systemd as init system. NixOS is of no exception. The [next section
> +](#sect-nixos-systemd-nixos) explains NixOS specific things worth
> +knowing.
> +
> +Without any arguments, `systmctl` the status of active units:

```suggestion
Without any arguments, `systemctl` the status of active units:
```
