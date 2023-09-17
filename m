From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpasn1: init at 20230207.0.0
Date: Sun, 17 Sep 2023 15:37:47 +0000
Message-ID: <248522.c1722503417@nixpkgs.nixlore.dev>
In-Reply-To: <248522@nixpkgs.nixlore.dev>
References: <248522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248522#issuecomment-1722503417
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexshpilkin Sorry I missed your open PR. I thought about the versioning quite a bit. IMO the config file is part of the tool, and seems to get far more often updated than the C file. Any idea how they handle updating the config file in Debian/Fedora without bumping the version? AUR uses `20210422.20220207`.
