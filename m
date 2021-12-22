From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multimc: 0.6.14
Date: Wed, 22 Dec 2021 00:27:02 +0000
Message-ID: <149923.c999186351@nixpkgs.nixlore.dev>
In-Reply-To: <149923@nixpkgs.nixlore.dev>
References: <149923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149923#issuecomment-999186351
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstream seems to make no movement to address the issue, maybe we can fix it on our end. (The upstream issue was closed as "Working as intended")
https://github.com/MultiMC/Launcher/issues/4328#issuecomment-991923874 suggests the `-d` or better `--dir` option would fix the issue. Can we set it in a wrapper and point it to something like `${XDG_DATA_HOME:-~/.local/share}/multimc`?
