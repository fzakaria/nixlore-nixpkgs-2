From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Sun, 02 Oct 2022 14:43:29 +0000
Message-ID: <185866.c1264660049@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1264660049
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds without error, and the version string becomes `0.4.0-devel3+` without git. But if this behaviour differs between systems, installing from release seems better.
And no, sed options are not being as intended. `sed -i "" "/git submodule update/d" GNUmakefile` would be correct.
