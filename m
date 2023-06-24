From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: 0.28.0 -> 0.30.1
Date: Sat, 24 Jun 2023 07:21:56 +0000
Message-ID: <237698.c1605296666@nixpkgs.nixlore.dev>
In-Reply-To: <237698@nixpkgs.nixlore.dev>
References: <237698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237698#issuecomment-1605296666
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks really good, thanks a lot! Can you put a line in the release notes that the python bindings were removed? We can remove that entry if we package those bindings again before 23.11.

Instead of removing the sequoia attributes from python packages, could you put a `throw` in `python-aliases.nix` saying that it was removed?

I'll test the PR later, probably during the day.
