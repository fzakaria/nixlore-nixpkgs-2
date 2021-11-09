From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: skip failing test
Date: Tue, 09 Nov 2021 15:46:25 +0000
Message-ID: <145097.c964276122@nixpkgs.nixlore.dev>
In-Reply-To: <145097@nixpkgs.nixlore.dev>
References: <145097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145097#issuecomment-964276122
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that all this test does is to return block count used by a file on file system I would guess it is unstable on filesystems with compression enabled.

Possible, but that would be a different issue. None of the ofborg evaluators have compression enabled.
