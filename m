From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio3: 3.2.8 -> 3.3
Date: Sat, 26 Dec 2020 13:54:50 +0000
Message-ID: <106460.c751357818@nixpkgs.nixlore.dev>
In-Reply-To: <106460@nixpkgs.nixlore.dev>
References: <106460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106460#issuecomment-751357818
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was not static linking, but patchelf corrupting the ELF file. Fixed in #107630.
