From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow use of "mac" as a pinentry flavor
Date: Sun, 02 Jul 2023 17:53:07 +0000
Message-ID: <240819.c1616749938@nixpkgs.nixlore.dev>
In-Reply-To: <240819@nixpkgs.nixlore.dev>
References: <240819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240819#issuecomment-1616749938
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a Home Manager problem. The `services.gpg-agent` should probably just accept a path to the pinentry binary rather than taking a flavor string and figuring out the path. The current approach disallows using custom pinentry builds or pinentry builds from a different Nixpkgs commit.
