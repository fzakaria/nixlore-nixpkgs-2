From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-music: rename dependency python-mpv -> mpv
Date: Mon, 07 Aug 2023 16:35:07 +0000
Message-ID: <247763.c1668228048@nixpkgs.nixlore.dev>
In-Reply-To: <247763@nixpkgs.nixlore.dev>
References: <247763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247763#issuecomment-1668228048
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to change the lock file, the Nix Python builder ignores it (it just uses the dependencies listed in `pyproject.toml` when you use `format = "flit"`)
