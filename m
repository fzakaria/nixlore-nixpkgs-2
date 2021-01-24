From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage deletes base image's /bin directory
Date: Sun, 24 Jan 2021 16:08:56 +0000
Message-ID: <110696.c766374245@nixpkgs.nixlore.dev>
In-Reply-To: <110696@nixpkgs.nixlore.dev>
References: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696#issuecomment-766374245
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. /bin appears to be a symlink to some other directory, at least on centos.
So, is this expected behavior? Can I install binaries to somewhere else to prevent /bin from being overwritten by nix-build?
