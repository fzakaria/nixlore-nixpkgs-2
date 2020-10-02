From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reintroduce lib output for systemd
Date: Fri, 02 Oct 2020 12:14:56 +0000
Message-ID: <99382.c702700774@nixpkgs.nixlore.dev>
In-Reply-To: <99382@nixpkgs.nixlore.dev>
References: <99382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99382#issuecomment-702700774
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind this doesn't work. As systemd tries to install files in `rootprefixdir` in `meson.build`.  we'd have to patch `sd_path_` instead so that it doesn't refer to `ROOTPREFIXDIR`
