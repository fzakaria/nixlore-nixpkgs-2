From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.10.0 -> 1.11.0
Date: Wed, 31 May 2023 08:24:32 +0000
Message-ID: <235149.c1569725672@nixpkgs.nixlore.dev>
In-Reply-To: <235149@nixpkgs.nixlore.dev>
References: <235149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235149#issuecomment-1569725672
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security-wise I would propose a backport to 23.05. This version introduces a number of algorithms that are considered more secure than the ones supported in 1.10.
