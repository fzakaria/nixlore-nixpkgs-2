From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us killed by SIGILL
Date: Tue, 24 May 2022 13:18:10 +0000
Message-ID: <174147.c1135913681@nixpkgs.nixlore.dev>
In-Reply-To: <174147@nixpkgs.nixlore.dev>
References: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147#issuecomment-1135913681
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't expect to be able to debug this, but could you post the output of `info proc mapping` and `bt` (and maybe `disassemble` if the output is short, particularly around the `=>` marker) from gdb on the SIGILL core?

To me this really feels like a zoom problem. You don't happen to be using an ancient or unusual processor do you?
