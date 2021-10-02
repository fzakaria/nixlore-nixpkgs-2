From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 20:58:41 +0000
Message-ID: <140317.r769525913@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#pullrequestreview-769525913
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks good and I'm always in favor of more testing :)

One thing that's unclear to me is how you chose these make targets.

Also, another way to do this (idk what's preferrable) would be to run all that code in `preTest` and then just do `checkTarget = [ "file-tests interopt-test" ] ++ optional …`
