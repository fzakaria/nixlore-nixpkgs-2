From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug option for GVfs
Date: Sat, 08 Jul 2023 13:19:22 +0000
Message-ID: <242278.c1627269358@nixpkgs.nixlore.dev>
In-Reply-To: <242278@nixpkgs.nixlore.dev>
References: <242278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242278#issuecomment-1627269358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug info is there for debugging with e.g. gdb.

You can use `systemd.user.services.gvfs-daemon.environment`. I do not see much of a point of a specialised option.
