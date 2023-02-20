From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix broken links to public assets
Date: Mon, 20 Feb 2023 10:23:41 +0000
Message-ID: <217025.c1436701576@nixpkgs.nixlore.dev>
In-Reply-To: <217025@nixpkgs.nixlore.dev>
References: <217025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1436701576
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's go with the symlink option, that was in fact the first way I patched the package for me internally. I wasn't aware that the `public` directory needs this specially placement in the filesystem tree and as such I switch from a symlink to moving the directory.

I just didn't notices that static images were broken after moving the `public` directory. (Presumably my browsers cache got in the way)
