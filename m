From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Midnight Commander references to an unexistent store path
Date: Sat, 17 Jul 2021 21:18:03 +0000
Message-ID: <130471.c881961086@nixpkgs.nixlore.dev>
In-Reply-To: <130471@nixpkgs.nixlore.dev>
References: <130471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130471#issuecomment-881961086
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delete /tmp/mc-kurnevsky

mc saves cache in /tmp
clone the mc repository and ripgrep `-Si --pcre2 "tmp.+user"`
