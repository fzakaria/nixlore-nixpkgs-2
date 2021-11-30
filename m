From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Invalid `SystemCallFilter`
Date: Tue, 30 Nov 2021 16:12:49 +0000
Message-ID: <148009.c982787137@nixpkgs.nixlore.dev>
In-Reply-To: <148009@nixpkgs.nixlore.dev>
References: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009#issuecomment-982787137
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, `mincore` is defined as a forbidden syscall, not as an allowed one as I had initially assumed.
I've edited the issue.
