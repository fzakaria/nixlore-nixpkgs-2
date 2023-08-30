From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch for references to store again
Date: Wed, 30 Aug 2023 22:24:48 +0000
Message-ID: <221408.c1699933658@nixpkgs.nixlore.dev>
In-Reply-To: <221408@nixpkgs.nixlore.dev>
References: <221408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221408#issuecomment-1699933658
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, there are some issues, see #222678

@lorenz both of our patches address the same file, so it would probably be best to merge them into a single patch which solves both issues (here's my patch from that pr: [dbus-activatable.patch](https://github.com/NixOS/nixpkgs/blob/3be6776dc8da6d91f912ffdecd9006ea95840b69/pkgs/development/libraries/flatpak/dbus-activatable.patch))
