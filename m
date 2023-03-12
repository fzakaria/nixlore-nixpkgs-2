From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openjdk (staging-next, aarch64-linux)
Date: Sun, 12 Mar 2023 10:45:49 +0000
Message-ID: <219513.c1465156932@nixpkgs.nixlore.dev>
In-Reply-To: <219513@nixpkgs.nixlore.dev>
References: <219513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219513#issuecomment-1465156932
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up being an openjdk build system bug.

Proposed the fix to `jdk` upstream as https://github.com/openjdk/jdk/pull/12992
