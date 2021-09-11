From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 11 Sep 2021 02:33:27 +0000
Message-ID: <128749.c917323055@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-917323055
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking we could try creating a separate fetcher for yarn. I wanted to test the reproducibility of yarn.
At the moment there is a [Peertube PR](https://github.com/NixOS/nixpkgs/pull/119110) that adds 28k lines of yarn.nix, that would be my prime target for trying the fetcher.
I believe that PR is just waiting a blessing to add those lines.
