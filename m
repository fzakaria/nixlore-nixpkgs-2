From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Tue, 02 May 2023 18:42:53 +0000
Message-ID: <229470.c1531972604@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1531972604
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff says it comes from `share/info/dir` file (an `.info` index file). I wonder how many tiles it's expected to be ran against the directory: 1 per file (then install order parallelism causes unstable index), 1 per directory with reliance on file order on file system, or inherent `install-info` non-determinism.
