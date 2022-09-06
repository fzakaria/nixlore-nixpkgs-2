From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 18:23:13 +0000
Message-ID: <189851.c1238503897@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238503897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How environment variables are set is complicated, might depend your shell and activation environment. Here’s mine, for the record (using fish on GNOME Shell):

```ShellSession
$ systemd-run --user --pipe env | grep ^PATH
Running as unit: run-u3853.service
PATH=/run/wrappers/bin:/home/jtojnar/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/jtojnar/.nix-profile/bin:/etc/profiles/per-user/jtojnar/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```
