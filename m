From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 06 Sep 2020 14:13:15 +0000
Message-ID: <97242.c687800664@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-687800664
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `appstream-qt` library was incorrectly pinned to the latest Qt version so that Plasma had mixed Qt 5.14 / Qt 5.15 dependencies through it.
