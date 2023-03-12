From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xivlauncher: closure does not include aria2
Date: Sun, 12 Mar 2023 16:25:27 +0000
Message-ID: <220065.c1465241040@nixpkgs.nixlore.dev>
In-Reply-To: <220065@nixpkgs.nixlore.dev>
References: <220065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220065#issuecomment-1465241040
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, seems like maybe there is not actually an idiomatic way to do it...

https://github.com/NixOS/nixpkgs/blob/237e2f744b3796598fda4c677f6e71d6885637e7/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix#L646-L657

https://github.com/NixOS/nixpkgs/blob/d8ae00eb919e0650f93e81dab891f923038116b5/pkgs/development/tools/build-managers/gradle/default.nix#L93-L99
