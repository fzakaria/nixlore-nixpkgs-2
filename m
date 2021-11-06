From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ansible-runner: 2.0.2 -> 2.0.3
Date: Sat, 06 Nov 2021 14:14:59 +0000
Message-ID: <144841.c962457983@nixpkgs.nixlore.dev>
In-Reply-To: <144841@nixpkgs.nixlore.dev>
References: <144841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144841#issuecomment-962457983
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it looks like we need to at least set `HOME` to a tempdir before the `checkPhase`

Added a `preCheck` script that sets `HOME` to a temporary directory.

Btw, I wasn't able to reproduce this problem. Any suggestion on how I could reproduce it?
