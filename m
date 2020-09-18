From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Fri, 18 Sep 2020 09:56:32 +0000
Message-ID: <98197.r491318816@nixpkgs.nixlore.dev>
In-Reply-To: <98197@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#pullrequestreview-491318816
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for adopting, but apart from some spelling (pkgs: _: vs final: prev:), your solution isn't complete.

Please either change the PR according to the comments or just revive #98185 and close this one, if spelling is not too important to you. I used `pkgs: _:` in #98185 because `_` is not used anyway, so it emphasises the overridden `pkgs`.
#98185 is functionally exactly what I am requesting.
