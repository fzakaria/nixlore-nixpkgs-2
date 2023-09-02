From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Sat, 02 Sep 2023 09:11:08 +0000
Message-ID: <252845.c1703773051@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-1703773051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer `enableFoo` boolean input argument without an explicit attribute but note that the sixel feature is [**not supported** by upstream](https://gitlab.gnome.org/GNOME/vte/-/commit/e0720853f59ebf54e022b4cd164de2d9b8a21fc1).
