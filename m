From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: litecli: build fails due to failing test
Date: Sat, 21 Jan 2023 21:01:52 +0000
Message-ID: <211482.c1399331908@nixpkgs.nixlore.dev>
In-Reply-To: <211482@nixpkgs.nixlore.dev>
References: <211482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211482#issuecomment-1399331908
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting I've found that the breakage is introduced by updating `sqlparse` to 0.4.3 in 539f174c28346323df925c65fcda7cea866c832e. 

I've raised this [upstream](https://github.com/dbcli/litecli/issues/153). It seems to be safe to ignore this error in nixpkgs.
