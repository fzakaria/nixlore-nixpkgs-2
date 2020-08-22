From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi: do not follow symlinks in PATH
Date: Sat, 22 Aug 2020 16:19:24 +0000
Message-ID: <95984.c678660266@nixpkgs.nixlore.dev>
In-Reply-To: <95984@nixpkgs.nixlore.dev>
References: <95984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95984#issuecomment-678660266
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, because I wasn't sure why it resolved the symlinks at all.  According to `hg blame`, this was related to an issue where there were duplicate entries in PATH that resolved to the same directory.  Therefore I didn't post a patch.
