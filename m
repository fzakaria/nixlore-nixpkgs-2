From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Fri, 02 Apr 2021 12:33:45 +0000
Message-ID: <118000.c812510721@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-812510721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the official Julia unit tests passing cleanly with this expression? I saw no `doCheck = true;` and I have an alternative expression for v1.6.0 based on the cleaned up one I made for v1.0.5 in a different PR, but I have not yet had the cycles to chase down all the test failures (hopefully Easter will remedy this).
