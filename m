From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: use libcxxrt on FreeBSD
Date: Sun, 22 Jan 2023 22:43:10 +0000
Message-ID: <211230.c1399629134@nixpkgs.nixlore.dev>
In-Reply-To: <211230@nixpkgs.nixlore.dev>
References: <211230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211230#issuecomment-1399629134
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split the `-lunwind` change into its own commit, since it turns out it's needed independently of the change to libcxxrt.  But I don't think there's any point in splitting it into a separate PR.
