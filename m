From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apsw` fails to build
Date: Thu, 07 Apr 2022 14:52:06 +0000
Message-ID: <167626.c1091839259@nixpkgs.nixlore.dev>
In-Reply-To: <167626@nixpkgs.nixlore.dev>
References: <167626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167626#issuecomment-1091839259
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's related to the use of `load_extension` but I really don't understand why the tests started failing given that nothing seems to have changed, it's caused by this code being executed: https://github.com/rogerbinns/apsw/blob/3.37.0-r1/tests.py#L8908-L8915
