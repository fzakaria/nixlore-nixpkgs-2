From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:52:04 +0000
Message-ID: <122058.c834690971@nixpkgs.nixlore.dev>
In-Reply-To: <122058@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#issuecomment-834690971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think building `python3.pkgs.igraph` is a good smoketest for this change, but its tests are sadly a little flaky.
