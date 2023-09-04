From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add shell completions
Date: Mon, 04 Sep 2023 19:30:48 +0000
Message-ID: <252783.c1705644024@nixpkgs.nixlore.dev>
In-Reply-To: <252783@nixpkgs.nixlore.dev>
References: <252783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252783#issuecomment-1705644024
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CCing maintainers of `prl-tools`: @catap @wegank.

This dependency was added in f41fc22 (#179582), but it seems pretty implausible to me.  I did:

`nix-build -A pkgs.linuxKernel.packageAliases.linux_default.prl-tools`

and then neither `grep -r timetrap result/` nor `grep -rE 't($|[^a-z])' result/` turns up anything that looks like an actual attempt to execute the `timetrap` or `t` commands provided by the `timetrap` package.
