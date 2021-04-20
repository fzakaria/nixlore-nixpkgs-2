From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 20 Apr 2021 06:28:38 +0000
Message-ID: <117881.c823009910@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-823009910
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried building on macOS (with https://github.com/NixOS/nixpkgs/pull/119923 cherrypicked in), and got the following error: https://gist.github.com/samuela/6074168cbb7194c59d0f396473af99a5.

I don't want macOS build failures to prevent this from going through however. I think best to merge the simplest thing that builds and passes the test suite on linux, and then macOS builds can always be fixed later.

EDIT: That failure seems to be fixed by adding `curl` to `nativeBuildInputs`, even though it's already in `buildInputs`. I'll post the new failure or success status once it finishes running.
