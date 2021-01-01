From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Fri, 01 Jan 2021 06:37:53 +0000
Message-ID: <108101.c753271162@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-753271162
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder (but have not extensively tested) if you can do something like `read -d $'\x04'` ([source](https://stackoverflow.com/questions/463913/how-would-you-represent-eof-in-bash#comment36832440_707948))? Not that you wouldn't still need to comment on a magical value... :)
