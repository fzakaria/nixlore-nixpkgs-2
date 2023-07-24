From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.9.43 -> 1.0.0
Date: Mon, 24 Jul 2023 10:32:40 +0000
Message-ID: <244483.c1647650929@nixpkgs.nixlore.dev>
In-Reply-To: <244483@nixpkgs.nixlore.dev>
References: <244483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244483#issuecomment-1647650929
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's related to my build fix which requires creating a folder in the `/build` directory. I guess on darwin it isn't using `/build` like on linux. I updated the PR to use `$build/build` which I have seen on another derivation although I have no clue if that's correct or not.
