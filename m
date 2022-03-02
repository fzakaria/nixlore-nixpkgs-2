From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Wed, 02 Mar 2022 11:09:54 +0000
Message-ID: <161146.c1056802411@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1056802411
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just rebased on unstable and had to rename it. I distinguish two types of aliases, the ones to handle renaming (typically a '_' that becomes a '-') for which it is LGTM to hard deprecate but some other aliases are cheap links to help users find software. For instance I've add `tshark` because that's the traditional (package) name for instance on ubuntu https://packages.ubuntu.com/search?keywords=tshark&searchon=names&suite=impish&section=all . The alias made tshark more discoverable so I am against its deletion. Not a hill I am willing to die on though.
