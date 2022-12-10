From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 10 Dec 2022 20:38:45 +0000
Message-ID: <176950.c1345380154@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1345380154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would generally recommend using the built-in fetcher, because it is designed not to leak the credentials.
On Hercules CI the built-in fetcher even uses a transient token.
That said, this PR looks like a good and well tested addition for those who need the fixed-output derivation approach instead.
