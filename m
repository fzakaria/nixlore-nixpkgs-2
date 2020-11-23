From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 13:21:34 +0000
Message-ID: <104662.c732158020@nixpkgs.nixlore.dev>
In-Reply-To: <104662@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#issuecomment-732158020
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there is certainly consensus to use `pname` and `version` instead of `name`, I am not so sure about changing the `repo` part in `fetchFromGitLab` / `fetchFromGitHub` expressions to use `pname`.
I am not sure if that's the correct semantics.. the project name might change while still having the source in the same git repository and vice versa. To my mind, these are actually separate pieces of information, that often just happen to agree.

 Either way thanks for working on this!
