From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Tue, 17 Nov 2020 21:19:44 +0000
Message-ID: <104094.rc525531356@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r525531356
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -264,6 +264,19 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     NixOS now defaults to the unified cgroup hierarchy (cgroupsv2), which has been made a default
> +     in other distributions, like Fedora 32.
> +     See the <link xlink:href="https://www.redhat.com/sysadmin/fedora-31-control-group-v2">Fedora Article for 32</link>
> +     for details on why this is desirable, and how it impacts containers.

I'm not sure we need to appeal to other distros as an "authority".  How about something like:
```suggestion
     NixOS now defaults to the unified cgroup hierarchy (cgroupsv2).
     See the <link xlink:href="https://www.redhat.com/sysadmin/fedora-31-control-group-v2">Fedora Article for 32</link>
     for details on why this is desirable, and how it impacts containers.
```
