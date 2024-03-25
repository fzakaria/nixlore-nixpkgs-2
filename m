From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse: use fuse3 as default.
Date: Mon, 25 Mar 2024 06:09:19 +0000
Message-ID: <150502.c2017295190@nixpkgs.nixlore.dev>
In-Reply-To: <150502@nixpkgs.nixlore.dev>
References: <150502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150502#issuecomment-2017295190
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this recently for something I was working on. It would be nice to see `fuse3` become the default, though from my initial impression, a lot of code bases do not work with simply swapping out `fuse2` for `fuse3`. In the meantime, people can work around the forbidden mount issue by creating a `tmpfs` mount point.
