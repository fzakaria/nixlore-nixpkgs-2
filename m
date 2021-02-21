From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sun, 21 Feb 2021 21:06:49 +0000
Message-ID: <113903.c782926656@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-782926656
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How will this work if everything is in the same cgroup?
>
> It will not work as systemd-oomd acts on a per-cgroup level. Applications will need to spawn processes into separate cgroups (e.g. with systemd-run) or use a desktop environment (e.g. GNOME, KDE) that does this for them.
