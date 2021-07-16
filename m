From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-svn
Date: Fri, 16 Jul 2021 17:09:37 +0000
Message-ID: <130381.c881594388@nixpkgs.nixlore.dev>
In-Reply-To: <130381@nixpkgs.nixlore.dev>
References: <130381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130381#issuecomment-881594388
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add `git.override { svnSupport = true; };` to your packages.
