From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: skip failing test
Date: Tue, 09 Nov 2021 11:15:54 +0000
Message-ID: <145097.c964052674@nixpkgs.nixlore.dev>
In-Reply-To: <145097@nixpkgs.nixlore.dev>
References: <145097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145097#issuecomment-964052674
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that all this test does is to return block count used by a file on file system I would guess it is unstable on filesystems with compression enabled.
