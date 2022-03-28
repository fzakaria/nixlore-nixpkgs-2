From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 15:21:10 +0000
Message-ID: <166086.c1080789511@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080789511
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime error is probably related to:
https://github.com/NixOS/nixpkgs/blob/e8ed7bf5202d9117a06f8f85844cc3b3c260fc78/pkgs/applications/networking/breitbandmessung/default.nix#L37-L48

https://github.com/NixOS/nixpkgs/blob/e8ed7bf5202d9117a06f8f85844cc3b3c260fc78/pkgs/applications/networking/breitbandmessung/default.nix#L106-L107

Perhaps @B4dM4n has some insight as to why this stopped working.
