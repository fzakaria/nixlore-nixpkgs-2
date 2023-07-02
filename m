From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: bwrap: can't chdir to $PWD: no such file or directory
Date: Sun, 02 Jul 2023 18:58:35 +0000
Message-ID: <241151.c1616774404@nixpkgs.nixlore.dev>
In-Reply-To: <241151@nixpkgs.nixlore.dev>
References: <241151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241151#issuecomment-1616774404
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be at least in part related to the fact that my project directory is not under `/home`…, if I move the direcotry to `$HOME`, it works…
