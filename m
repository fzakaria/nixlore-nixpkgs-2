From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Sat, 12 Nov 2022 16:19:08 +0000
Message-ID: <200639.c1312518996@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1312518996
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Feel free to upstream that patch, as it is right now though I doubt that this patch will work on non-Nix systems, their CMakeLists.txt contains too many `if(WIN32)`/`if(APPLE)` conditions. My CMake-fu isn't good enough to ensure it works on all of their supported systems.
