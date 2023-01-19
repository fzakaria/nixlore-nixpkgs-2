From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxload: changed $out/sbin to $out/bin
Date: Thu, 19 Jan 2023 23:42:31 +0000
Message-ID: <211624.c1397749122@nixpkgs.nixlore.dev>
In-Reply-To: <211624@nixpkgs.nixlore.dev>
References: <211624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211624#issuecomment-1397749122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is not using the sbin directory because the binaries in it lack the setuid bit. A special wrapper must be used to get the bit.
