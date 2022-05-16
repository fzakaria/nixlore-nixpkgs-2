From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Extension GSconnect does not show menu nor activates its daemon
Date: Mon, 16 May 2022 21:50:08 +0000
Message-ID: <173301.c1128172139@nixpkgs.nixlore.dev>
In-Reply-To: <173301@nixpkgs.nixlore.dev>
References: <173301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173301#issuecomment-1128172139
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the path, `/home/david/.local/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/daemon.js:18:13`, you seem to have installed the extension manually, rather than through Nix. That is not supported for anything but the simplest extensions since many of them require changes to have extra dependencies available.
