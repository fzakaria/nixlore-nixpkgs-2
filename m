From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 16:57:40 +0000
Message-ID: <221604.c1483121994@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1483121994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally all desktops must add autoexec to `xdg-user-dirs-update` by default

That should be handled by `xdg-user-dirs` being in `envirohnment.systemPackages` and the desktop environment supporting [XDG autostart spec](https://specifications.freedesktop.org/autostart-spec/autostart-spec-0.5.html) – nothing DE-specific.

Unless the desktop explicitly decides to ignore `xdg-user-dirs.desktop` autostart entry. But it is probably more likely that autostart is broken.
