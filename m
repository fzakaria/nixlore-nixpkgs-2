From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Invalid `SystemCallFilter`
Date: Sun, 05 Dec 2021 16:03:22 +0000
Message-ID: <148009.c986256409@nixpkgs.nixlore.dev>
In-Reply-To: <148009@nixpkgs.nixlore.dev>
References: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009#issuecomment-986256409
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124, what's the reason for prohibiting `mincore`? nginx is the only NixOS service where this syscall is explicitly excluded.
