From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: fix calculation of max line length
Date: Fri, 23 Oct 2020 18:07:04 +0000
Message-ID: <101472.c715494877@nixpkgs.nixlore.dev>
In-Reply-To: <101472@nixpkgs.nixlore.dev>
References: <101472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101472#issuecomment-715494877
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and there are multiple hits for "/bin/echo" in the code base, but the remaining ones are only in the test suite. I guess we _could_ mass-replace "/bin/echo", but I'm not feeling like it.
