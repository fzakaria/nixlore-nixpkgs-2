From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libint: enable cmake build
Date: Fri, 06 Aug 2021 11:46:57 +0000
Message-ID: <132879.c894204679@nixpkgs.nixlore.dev>
In-Reply-To: <132879@nixpkgs.nixlore.dev>
References: <132879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132879#issuecomment-894204679
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just add a cmake file to the output (e.g. into `$out/share/cmake`). That is a common practice, for example, for packages that are lacking a `pkg-config` file.
