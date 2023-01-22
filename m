From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ibis-framework: 3.2.0 -> 4.0.0
Date: Sun, 22 Jan 2023 13:33:22 +0000
Message-ID: <211683.c1399489435@nixpkgs.nixlore.dev>
In-Reply-To: <211683@nixpkgs.nixlore.dev>
References: <211683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211683#issuecomment-1399489435
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last push was a rebase to fix conflicts. The changes for fixing conflicts were renaming `checkInputs` to `nativeCheckInputs` and dropping the `python3Packages.parameterized` change since that got fixed separately by #211974
