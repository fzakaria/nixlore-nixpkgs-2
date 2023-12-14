From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: AuthorizedKeysCommand permissions problem
Date: Thu, 14 Dec 2023 22:34:21 +0000
Message-ID: <94653.c1856824151@nixpkgs.nixlore.dev>
In-Reply-To: <94653@nixpkgs.nixlore.dev>
References: <94653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94653#issuecomment-1856824151
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im not sure what you mean by that? You need to provide a command to this option and make sure that the command isn't a symlink. The only addition at this point would be to point this out in documentation.

What were you thinking?
