From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonRelaxDepsHook: fix usage in packages with `-` in pname
Date: Sun, 12 Jun 2022 10:49:54 +0000
Message-ID: <176721.c1153126984@nixpkgs.nixlore.dev>
In-Reply-To: <176721@nixpkgs.nixlore.dev>
References: <176721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176721#issuecomment-1153126984
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed one additional (possible) issue.

@ofborg build archivy gitless python3Packages.testtools python3Packages.pysigma-backend-insightidr
