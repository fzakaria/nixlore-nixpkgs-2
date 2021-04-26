From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 13:52:06 +0000
Message-ID: <120638.c826852869@nixpkgs.nixlore.dev>
In-Reply-To: <120638@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#issuecomment-826852869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has no tests, so please add `doCheck = false;` with an appropriate comment.
