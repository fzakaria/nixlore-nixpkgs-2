From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask-admin: 1.6.0 -> 1.6.1
Date: Fri, 24 Feb 2023 14:20:14 +0000
Message-ID: <218008.c1443747842@nixpkgs.nixlore.dev>
In-Reply-To: <218008@nixpkgs.nixlore.dev>
References: <218008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218008#issuecomment-1443747842
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests were disabled in #217998. There is now a [report](https://github.com/flask-admin/flask-admin/issues/2343) about issues with Python 3.11 due to `inspect.getargspec` with is still present.
