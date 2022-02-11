From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.furo: 2021.10.9 -> 2022.1.2
Date: Fri, 11 Feb 2022 11:00:35 +0000
Message-ID: <155717.c1036087494@nixpkgs.nixlore.dev>
In-Reply-To: <155717@nixpkgs.nixlore.dev>
References: <155717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155717#issuecomment-1036087494
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was updated in 7b890d59335f78ff3a06b237b3d06d06c7fe0e78.
The commit should be reverted or someone needs to fix webpack.
Alternatively (but less desirable IMO) we could mark furo as broken and patch kitty to not build the documentation.
