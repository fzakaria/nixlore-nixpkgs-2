From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome is super buggy/broken after a recent upgrade
Date: Fri, 07 Jul 2023 22:23:38 +0000
Message-ID: <242113.c1626299441@nixpkgs.nixlore.dev>
In-Reply-To: <242113@nixpkgs.nixlore.dev>
References: <242113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242113#issuecomment-1626299441
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, found a fix/the cause, as described in https://bbs.archlinux.org/viewtopic.php?pid=2098657#p2098657, do `rm -rf .config/google-chrome/Default/GPUCache/`
