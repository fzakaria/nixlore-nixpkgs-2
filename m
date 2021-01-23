From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sat, 23 Jan 2021 14:28:12 +0000
Message-ID: <110545.c766087894@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766087894
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien Thanks, this seemed to do the trick. Just made a commit.

I also modified these last two lines and the `node2nix` invocation: the `--no-copy-node-env` will always force the generator not to overwrite the existing `node-env.nix` file that the expression is referring to.
