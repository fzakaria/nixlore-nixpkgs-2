From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imlib2: support webp by default, use full package in image viewers
Date: Mon, 26 Sep 2022 21:34:05 +0000
Message-ID: <193096.c1258658891@nixpkgs.nixlore.dev>
In-Reply-To: <193096@nixpkgs.nixlore.dev>
References: <193096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193096#issuecomment-1258658891
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at the size of the full closure of that package, not just the package alone.

My suggestion would be for `feh` to use `imlib2Full` instead of `imlib2` - it is exactly the sort of package that would want to have the full complement of image formats supported.
