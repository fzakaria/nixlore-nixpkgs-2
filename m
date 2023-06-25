From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Sun, 25 Jun 2023 21:11:44 +0000
Message-ID: <239384.c1606262465@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1606262465
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mono issue seems unrelated. They are/were building with `-no_weak_imports`, which means the build fails with an older deployment target because a weak reference is necessary but not allowed.
