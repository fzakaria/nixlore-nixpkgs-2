From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.2 -> 2.4.3 (security)
Date: Mon, 17 Jan 2022 18:48:59 +0000
Message-ID: <155253.c1014812075@nixpkgs.nixlore.dev>
In-Reply-To: <155253@nixpkgs.nixlore.dev>
References: <155253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155253#issuecomment-1014812075
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The security issues are not very urgent, I assume?

It depends on your threat model. I could argue for both sides — not to underestimate or not to over-panic. I cannot rule out that some of these may lead to more than denial of service (e.g. code execution) and some parties have assigned 8 out of 10. At the same time, I'm not aware of exploitability without large files and exploits beyond DoS are not something I know of. There is one individual on Twitter, who commented that one of these was a past zero-day of them, but I have not heard back from them, if they got more than DoS out of them. @vcunat does that answer the question?
