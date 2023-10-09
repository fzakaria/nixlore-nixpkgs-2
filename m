From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Mon, 09 Oct 2023 14:40:51 +0000
Message-ID: <257890.c1753142571@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#issuecomment-1753142571
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@autrimpo Thanks for the report! Can you try again with the commit I just pushed? Seems like the Rider binaries weren't patched properly so far. The IDE starts fine again for me but I'm not using Rider so can't easily test more.
