From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Sun, 22 May 2022 11:11:05 +0000
Message-ID: <170946.c1133872164@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1133872164
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm keeping an eye on it. But would it be possible to make a PR against staging-next directly with a commit just to enable the parallel wine build? When I made the binutils PR the flag was not yet set to `false` on staging so I couldn't add a commit for that at the time.
