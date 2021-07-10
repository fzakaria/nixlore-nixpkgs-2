From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver.py: handle qemu process exit
Date: Sat, 10 Jul 2021 10:25:28 +0000
Message-ID: <129829.r703490386@nixpkgs.nixlore.dev>
In-Reply-To: <129829@nixpkgs.nixlore.dev>
References: <129829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129829#pullrequestreview-703490386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The duplication is mildly concerning. As is the mixing of general vm test logic and the socket-level protocol logic.

These are pre-existing conditions though, only highlighted by this PR.

If you want to follow this up with refactoring that would be amazing.

Reviewed-by: roberth <roberth@users.noreply.github.com>
