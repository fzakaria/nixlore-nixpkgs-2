From: "otargowski" <otargowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apipkg` build failure on x86_64-linux as of `e3f7ddd4`
Date: Wed, 14 Jun 2023 14:10:04 +0000
Message-ID: <236949.c1591287896@nixpkgs.nixlore.dev>
In-Reply-To: <236949@nixpkgs.nixlore.dev>
References: <236949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236949#issuecomment-1591287896
X-GitHub-Login: otargowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A ``git bisect`` shows that 02c6a5257f254f3c61a2f70d7785a7a6f26e9f1c broke this package.

Another python package that fails to build because of apipkg is requests.
