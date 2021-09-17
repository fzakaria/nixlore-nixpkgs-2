From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] boost: default to boost 1.77 and refactor
Date: Fri, 17 Sep 2021 18:00:37 +0000
Message-ID: <138309.c921981014@nixpkgs.nixlore.dev>
In-Reply-To: <138309@nixpkgs.nixlore.dev>
References: <138309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138309#issuecomment-921981014
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do to the addition of patches in boost-build, boost 1.77 currently fails in the patch phase. Solving that without breaking old versions of boost on darwin is needed.
