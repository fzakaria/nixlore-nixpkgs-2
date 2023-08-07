From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 07 Aug 2023 12:37:26 +0000
Message-ID: <241558.c1667779196@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1667779196
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just do `git switch master` and then cherry pick the commits like this: `git cherry-pick fdfcecedb72326c19772b4720a2e9c6df46347db 4324abf898a0ff5a14fe4b740f81f97ddc2e34a8 90500b167084b87a385c68f29de128418bc2da35` if you checked out this branch locally with `gh pr checkout 241558`. and then you can test locally without problem
