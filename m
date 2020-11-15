From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.11.01.1 -> 2020.11.12
Date: Sun, 15 Nov 2020 16:31:16 +0000
Message-ID: <103720.c727597646@nixpkgs.nixlore.dev>
In-Reply-To: <103720@nixpkgs.nixlore.dev>
References: <103720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103720#issuecomment-727597646
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I'm running `git checkout master&&git pull&& nix-review pr 103720` and then `youtube-dl` and getting the same error as yesterday. If I check out the PR branch manually and do `nix-build . -A youtube-dl&&./result/bin/youtube-dl` it works fine though. I'm not sure what nix-review does that gives me a different `youtube-dl` executable in the PATH.
