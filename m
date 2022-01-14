From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Add official tailwindcss plugins
Date: Fri, 14 Jan 2022 23:29:11 +0000
Message-ID: <153677.c1013540617@nixpkgs.nixlore.dev>
In-Reply-To: <153677@nixpkgs.nixlore.dev>
References: <153677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153677#issuecomment-1013540617
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test I checked out latest master branch, ran the Node generate script, then ran `./result/bin/tailwindcss --help`. I end up with `tailwindcss` 3.0.14 and indeed it fails with the same error from above. So it seems `nodePackages.tailwindcss` is set to break with the next update of Node packages.
