From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Wed, 11 Jan 2023 03:41:31 +0000
Message-ID: <209374.c1378202695@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1378202695
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of wrapping by adding each individual item to PATH, how about building an environment using `symlinkJoin` or similar and than add that instead? That's what I've been doing in general to avoid exactly the issue of PATH length limitations.
