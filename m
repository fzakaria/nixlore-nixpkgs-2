From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add missing new services to changelog
Date: Wed, 25 May 2022 18:27:04 +0000
Message-ID: <174330.rc881984353@nixpkgs.nixlore.dev>
In-Reply-To: <174330.patch.9cbb75f315bc@nixpkgs.nixlore.dev>
References: <174330@nixpkgs.nixlore.dev> <174330.patch.9cbb75f315bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174330#discussion_r881984353
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -59,6 +59,47 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +- [K40-Whisperer](https://www.scorchworks.com/K40whisperer/k40whisperer.html), Control software for the stock K40 Laser controller, Available as [programs.k40-whisperer](#opt-programs.k40-whisperer.enable)
> +
> +- [k3b](https://userbase.kde.org/K3b), the KDE disk burning application, Available as [programs.k3b](#opt-programs.k3b.enable)
> +
> +- [NNCP](http://www.nncpgo.org), NNCP (Node to Node copy) utilities and configuration, Available as [programs.nncp](#opt-programs.nncp.enable)
> +
> +- [Corosync](https://corosync.github.io/corosync/) and [Pacemaker](https://clusterlabs.org/pacemaker/), A open-source high availability resource manager, Available as [services.corosync](#opt-services.corosync.enable)
> +  [services.pacemaker](#opt-services.pacemaker.enable)

```suggestion
- [Corosync](https://corosync.github.io/corosync/) and [Pacemaker](https://clusterlabs.org/pacemaker/), A open-source high availability resource manager, Available as [services.corosync](#opt-services.corosync.enable) and  [services.pacemaker](#opt-services.pacemaker.enable)
```
