From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Fri, 17 Sep 2021 14:05:10 +0000
Message-ID: <136119.c921824166@nixpkgs.nixlore.dev>
In-Reply-To: <136119@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#issuecomment-921824166
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I had mistakenly included a change to support `buildFlags` in `buildPerlPackage`:
https://github.com/NixOS/nixpkgs/pull/136119/files#diff-b8f33964a93f34e19fdee3d032e64396c384b7b652f1e167a708b21ab79a0ba9L53-R53
It should return back to a more reasonable build now.
