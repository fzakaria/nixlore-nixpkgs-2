From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 18 May 2021 13:37:06 +0000
Message-ID: <122559.c843178553@nixpkgs.nixlore.dev>
In-Reply-To: <122559@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#issuecomment-843178553
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate this being merged, but because of the last commit that was added, this fails to build with Python 2 (I've double-checked that this is the case on `master` after the merge) - which is why I had it disabled like I did, see [this comment](https://github.com/NixOS/nixpkgs/pull/122559#discussion_r634319972).
