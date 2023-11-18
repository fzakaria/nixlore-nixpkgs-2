From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `podman` package run-time requires `catatonit`, but isn't including it
Date: Sat, 18 Nov 2023 21:55:35 +0000
Message-ID: <243350.c1817659016@nixpkgs.nixlore.dev>
In-Reply-To: <243350@nixpkgs.nixlore.dev>
References: <243350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243350#issuecomment-1817659016
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mtalexan is this still an issue? I've tried to reproduce it on NixOS/unstable and Fedora 38/nixpkgs23.05 but it worked on both systems as expected.

`catatonit` was added as a dependency to the podman package end of February this year: https://github.com/NixOS/nixpkgs/pull/218355
Maybe your system didn't include that change at the time of opening this issue?
