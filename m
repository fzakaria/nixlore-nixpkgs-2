From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Wed, 12 May 2021 08:31:26 +0000
Message-ID: <122689.c839579141@nixpkgs.nixlore.dev>
In-Reply-To: <122689@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#issuecomment-839579141
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should probably just not test coverage on Darwin, since upstream clearly doesn't.  And there's not really any reason lack of test coverage should cause the build to fail.  What do you think?
