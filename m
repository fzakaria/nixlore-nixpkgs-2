From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitMinimal reproducibly fails t3910-macos-precompose.sh on ZFS with formD normalization
Date: Thu, 29 Sep 2022 01:00:11 +0000
Message-ID: <185882.c1261619378@nixpkgs.nixlore.dev>
In-Reply-To: <185882@nixpkgs.nixlore.dev>
References: <185882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185882#issuecomment-1261619378
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue, and I've submitted a patch to fix it (see https://github.com/git/git/pull/1351). When it gets accepted, we can backport it here until it lands in a release. (If it gets accepted quickly enough, this should be done instead of #191423.)
