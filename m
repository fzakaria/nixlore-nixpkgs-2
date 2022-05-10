From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: fix sha256 for x86_64-linux/aarch64-linux
Date: Tue, 10 May 2022 17:48:32 +0000
Message-ID: <172284.c1122694055@nixpkgs.nixlore.dev>
In-Reply-To: <172284@nixpkgs.nixlore.dev>
References: <172284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172284#issuecomment-1122694055
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can diffoscope the entire deps tarball, yeah.

In this case, @Mindavi I think you're on a commit that doesn't include this one, because the specified hash in your output is the old fetchAttrs hash before this commit, and the got hash is the one _after_ this commit.
