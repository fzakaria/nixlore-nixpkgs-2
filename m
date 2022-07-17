From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 09:33:53 +0000
Message-ID: <181819.c1186459531@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1186459531
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need to update `libadwaita` on alpha Package don't expect latest version, even in https://github.com/bottlesdevs/Bottles/blob/2022.7.14-brescia-3/.github/workflows/build_pkgs_release.yml listed [libadwaita-dev](https://packages.ubuntu.com/jammy/libadwaita-1-dev) which in Ubuntu is based on libadwaita 1.1.0

With 1.1.3 (master) it fails to start with:

```
AttributeError: 'gi.repository.Adw' object has no attribute 'EntryRow'
```

And per AUR, it's needed https://aur.archlinux.org/packages/bottles (check comments on libadwaita-git and libadwaita 1.2.0).
