From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Thu, 19 May 2022 07:50:02 +0000
Message-ID: <170545.c1131358052@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1131358052
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can fix the error by adding `export TERM=kitty` to the `checkPhase`. but I'm confused about why the test expects it to be `kitty` since it's usual `xterm-kitty` when in Kitty.

@ofborg build kitty
