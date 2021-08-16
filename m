From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.21.2 -> 0.23.1
Date: Mon, 16 Aug 2021 12:11:16 +0000
Message-ID: <131559.c899460434@nixpkgs.nixlore.dev>
In-Reply-To: <131559@nixpkgs.nixlore.dev>
References: <131559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131559#issuecomment-899460434
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out, that one needs to run gulp to build some CSS and JavaScript files to make furo work correctly. Instead of doing that, I just pull the package from PyPI instead, which has all the files already compiled.
When the PR adding furo is merged, I'll update this PR to the latest kitty version.
