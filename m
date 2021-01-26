From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: fixes for mount points
Date: Tue, 26 Jan 2021 15:14:11 +0000
Message-ID: <110825.c767610586@nixpkgs.nixlore.dev>
In-Reply-To: <110825@nixpkgs.nixlore.dev>
References: <110825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110825#issuecomment-767610586
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am only using two appimage apps: `rambox` and `ledger-live-desktop`. I had issues on both which are fixed by this PR. I think besides appimages the other big user of FHS is Steam, which I don't use and therefore haven't tested. Probably makes sense to test manually before merging this PR.
