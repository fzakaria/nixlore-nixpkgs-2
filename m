From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 08:29:57 +0000
Message-ID: <160682.c1045967248@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045967248
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shortly, there is no builtin schema from librime in the master branch. You have to config them manually. So this is not a bug.

1. The reason why other distrubtion has default schemas such as archlinux is that the maintainers add extra dependencies or files into these packages.
2. The reason why NixOS 21.11 has default schemas is that `brise` isn't removed in this branch. But it is deprecated and there is no default schemas in the future releases of nixos.
3. The librime isn't released with default schemas now.
4. You should use plum or manually install schemas and config them.
