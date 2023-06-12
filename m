From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: disable failing test `test.fileclone` on aarch64-darwin
Date: Mon, 12 Jun 2023 17:59:03 +0000
Message-ID: <237145.c1587813056@nixpkgs.nixlore.dev>
In-Reply-To: <237145@nixpkgs.nixlore.dev>
References: <237145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237145#issuecomment-1587813056
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think hydra darwin builders use ZFS, which has caused some problems before. Let's put that in a comment as the probable cause, then I'm OK to merge this.
