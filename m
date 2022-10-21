From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 09:36:49 +0000
Message-ID: <196994.c1286709709@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286709709
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I would suggest leaving it `default.nix` as it belongs to the package itself (and not necessarily the wrapper)

It's about superficial additions just to launch the code in various environments, and seems prone to future breakage if the naming scheme drifts, that would be nice to fix without rebuilds for testing…
