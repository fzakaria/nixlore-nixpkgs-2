From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sat, 13 Mar 2021 01:37:56 +0000
Message-ID: <108414.c797843929@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797843929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more important pain point though is that Gnome shell major bumps are rough. In the time around the update, few extensions are updated. If we filter all extensions that haven't updated yet, this means that users' config might not build once unstable bumped the version.

I meant just listing latest available version no matter which version it targets. Either it will be compatible with the GNOME Shell in Nixpkgs or it will not. Keeping the older versions will not really help for newer versions of Nixpkgs (or Arch, which updates even faster than us right now).

> Sometimes, older extensions work just fine so there should be a possibility to access them either way.

Actually, I just learnt GNOME Shell 40 requires explicit support declaration for extensions again: https://blogs.gnome.org/shell-dev/2021/03/12/gnome-40-your-extension/
