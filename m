From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 8.32 -> 9.0
Date: Mon, 27 Sep 2021 19:45:54 +0000
Message-ID: <139541.c928214884@nixpkgs.nixlore.dev>
In-Reply-To: <139541@nixpkgs.nixlore.dev>
References: <139541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139541#issuecomment-928214884
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably good to go now. I was able to build:
- The small channel on x86_64-linux
- stdenv for x86_64-darwin
- Parts of the small channel on aarch64 due to my limited computing resources on that platform. No builds failed, just most of them are still running. Succeeding are stdenv, gettext, and vim
