From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: fix darwin build
Date: Tue, 30 Nov 2021 23:05:29 +0000
Message-ID: <148073.c983108370@nixpkgs.nixlore.dev>
In-Reply-To: <148073@nixpkgs.nixlore.dev>
References: <148073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148073#issuecomment-983108370
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the cmake flag -DCMAKE_SKIP_BUILD_RPATH=OFF is preferable, if it works here.
