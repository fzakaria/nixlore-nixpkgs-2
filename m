From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Sun, 10 Jan 2021 16:50:11 +0000
Message-ID: <108672.c757506778@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-757506778
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no I do not, so probably my issue is not related.
Still we could also compare (I have gdm.debug = true)
`journalctl -u display-manager -b`
[gdm.log](https://github.com/NixOS/nixpkgs/files/5792932/gdm.log)
Where I think for me there are a few interesting lines,
the ones related to wayland (I do not get why I am not seeing a wayland session) but I don't see any particularly interesting ones
and
`Failed to identify the current session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files` and similar
