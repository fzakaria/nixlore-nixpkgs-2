From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: set default system certificate path
Date: Fri, 31 Jul 2020 06:43:10 +0000
Message-ID: <94024.c666958586@nixpkgs.nixlore.dev>
In-Reply-To: <94024@nixpkgs.nixlore.dev>
References: <94024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94024#issuecomment-666958586
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requests falls back to what the certifi package offers. https://2.python-requests.org/en/master/user/advanced/#ca-certificates
Not having gone through the code, this will likely kill that fallback method.

Is setting the environment variable no option?

Example https://github.com/NixOS/nixpkgs/pull/71291/files#diff-3ac514cd8063d3114597ce7aa42b27cfR210
