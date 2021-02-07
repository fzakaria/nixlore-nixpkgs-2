From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-authenticator: 0.4.0 -> 0.5.2
Date: Sun, 07 Feb 2021 20:45:54 +0000
Message-ID: <109015.r585071376@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015#pullrequestreview-585071376
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set ldflags to `-s -w` at the minimum to shrink the size of the binary (look for examples in nixpkgs). I recommend also looking upstream if they support embedding a version in the binary.
