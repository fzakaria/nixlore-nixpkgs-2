From: "sarahhodne" <sarahhodne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Tue, 01 Jun 2021 12:56:28 +0000
Message-ID: <125198.c852101987@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-852101987
X-GitHub-Login: sarahhodne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this today as well, trying to get reproducible builds with Go working. I can reproduce with nixpkgs 6933d068c5d2fcff398e802f7c4e271bbdab6705, using the `go` package (`go1.16.4`).
