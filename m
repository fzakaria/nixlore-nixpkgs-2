From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Tue, 01 Dec 2020 13:30:08 +0000
Message-ID: <105052.c736552142@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-736552142
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evolution is not a standalone executable. It requires some dbus services (evolution-data-server) to be functional, and I think the corresponding dbus configuration files are not modifiable by an unprivileged user on a "normal" distro. So unfortunately, it looks like the design of evolution prevents installing it correctly for an unprivileged user.

I don't think there is any documentation besides the existence of the option: https://search.nixos.org/options?channel=20.09&from=0&size=30&sort=relevance&query=evolution

I have no idea about the kde apps you mentioned.
