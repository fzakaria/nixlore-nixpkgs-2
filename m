From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode on the Plasma Wayland session does not know how to use a secret agent (gnome-keyring or kwallet)
Date: Thu, 03 Nov 2022 10:12:36 +0000
Message-ID: <125642.c1301882979@nixpkgs.nixlore.dev>
In-Reply-To: <125642@nixpkgs.nixlore.dev>
References: <125642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125642#issuecomment-1301882979
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing right now, it seems it has been fixed: VSCodium (XWayland) can access `kwallet` on Plasma Wayland (I didn't enable `gnome-keyring`).
