From: "dag-h" <dag-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Wed, 30 Aug 2023 20:58:50 +0000
Message-ID: <251811.c1699834407@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1699834407
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that’s totally my bad, I had my `XDG_DATA_HOME` set to `$HOME/.local` instead of `$HOME/.local/share`.
