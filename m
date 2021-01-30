From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] keepassxc: 2.6.2 -> 2.6.3
Date: Sat, 30 Jan 2021 12:36:36 +0000
Message-ID: <110921.c770206183@nixpkgs.nixlore.dev>
In-Reply-To: <110921@nixpkgs.nixlore.dev>
References: <110921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110921#issuecomment-770206183
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also fails to build on Catalina when using sandboxed build (it builds fine without the sandbox), with a "Segmentation fault 11" like described in #97194, but that seems to be a general problem with Qt on macOS (https://github.com/NixOS/nixpkgs/search?q=lrelease&type=issues, and look at the build results for macOS).
