From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmocka: 1.1.5 -> 1.1.6
Date: Tue, 21 Feb 2023 11:37:32 +0000
Message-ID: <217469.c1438329545@nixpkgs.nixlore.dev>
In-Reply-To: <217469@nixpkgs.nixlore.dev>
References: <217469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217469#issuecomment-1438329545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, it's a big rebuild on linux (around 16k for x86_64).  Maybe we'd better upgrade just on darwin for now?  In that case the patching wouldn't be needed either.  And then later rebuild to this PR's state for `staging` branch.
