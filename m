From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B4 -> B5.0.1
Date: Sun, 02 Jan 2022 00:53:53 +0000
Message-ID: <152171.c1003643687@nixpkgs.nixlore.dev>
In-Reply-To: <152171@nixpkgs.nixlore.dev>
References: <152171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152171#issuecomment-1003643687
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how does the SDL change make this unable to be backported? B4 already didn't use SDL and was only still a buildInput because it provided an x11 or opengl dependency.
https://github.com/gnif/LookingGlass/blob/B4/client/CMakeLists.txt#L35
