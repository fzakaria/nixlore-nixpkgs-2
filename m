From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: missing LXD LTS versions on nixos stable channel
Date: Mon, 04 Sep 2023 16:47:56 +0000
Message-ID: <93720.c1705531581@nixpkgs.nixlore.dev>
In-Reply-To: <93720@nixpkgs.nixlore.dev>
References: <93720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93720#issuecomment-1705531581
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time in an out of tree repo supporting both latest and LTS. Maintaining the LTS version is a non-trivial amount of effort due to the speed at which other dependency packages are updated in nixpkgs. In some cases it requires pinning downgraded versions in order to keep working.

On the bright side, latest releases of LXD are quite well tested and stable.

I'd be happy to review and help anybody who wants this to happen. Given the age of this issue, I'm going to close this for now. Please reopen or ping me if you'd like to discuss further.
