From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Sun, 21 May 2023 16:23:05 +0000
Message-ID: <154261.c1556218540@nixpkgs.nixlore.dev>
In-Reply-To: <154261@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#issuecomment-1556218540
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chayleaf According to [the guidelines](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines), I don't think so, since it's an application,

however, if you use `python3.pkgs.maubot` and maubot is an application, you can't `import maubot` or do `python3 -m maubot`. Maubot as a python package is important for plugin development.
