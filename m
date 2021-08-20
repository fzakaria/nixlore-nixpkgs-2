From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Fri, 20 Aug 2021 10:42:18 +0000
Message-ID: <134917.c902604125@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-902604125
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI Fedora uses both bintuils 2.37 and glibc 2.34 (https://fedoraproject.org/wiki/Changes/GNUToolchainF35, https://github.com/NixOS/nixpkgs/pull/133431).

Since I had some very weird linker errors with glibc 2.34 (haven't taken a closer look yet due to time constraints), bintuils 2.37 **may** be  needed to make it work properly :)
