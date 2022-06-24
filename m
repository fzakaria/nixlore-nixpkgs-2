From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Fri, 24 Jun 2022 16:38:50 +0000
Message-ID: <171928.c1165745434@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1165745434
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About when can we expect this issue to be fixed?

I have extracted the fix for 4_0 and 4_2, in case that helps you.
Feel free to review at: https://github.com/NixOS/nixpkgs/pull/178881

4_4 and 5 still errors. (There was some other newer change that broke it (again). I haven't bisected it.)
