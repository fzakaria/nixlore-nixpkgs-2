From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 19:55:42 +0000
Message-ID: <177693.c1156870997@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156870997
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really nice if build inputs looked at `meta.priority`, IMO.  There are other situations where it'd be nice — e.g. I have a shell.nix with both virtiofsd and qemu, and I have to make sure to specify them in the right order so I don't get QEMU's deprecated built-in virtiofsd ahead in PATH.
