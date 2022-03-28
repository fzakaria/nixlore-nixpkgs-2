From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 10:14:13 +0000
Message-ID: <165975.c1080462393@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080462393
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, Tilix supports both `tilix -e test.sh --randomarg` and `tilix -e "test.sh --randomarg"` (I added `test.sh` on `PATH`).

~~Though going [through a desktop file](https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080438862), it will work only when another Tilix window is running. Otherwise it will just print some startup warning and briefly open a window (immediately destroying it), and then do nothing.~~
