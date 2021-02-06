From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] zfs: 2.0.1 -> 2.0.2
Date: Sat, 06 Feb 2021 16:34:40 +0000
Message-ID: <111796.c774503793@nixpkgs.nixlore.dev>
In-Reply-To: <111796@nixpkgs.nixlore.dev>
References: <111796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111796#issuecomment-774503793
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fairly safe -- the path sanitizer patch was removed because it was merged into this new upstream release. It passes our tests.

/status needs_merger
