From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Sat, 17 Oct 2020 21:43:49 +0000
Message-ID: <97479.c711084093@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-711084093
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... I quite need #99587 merged to be able to backport it to 20.09, but its dependencies are now broken on `master`.

Assuming the dependencies aren't broken on 20.09, would it be permissible in this extraordinary case to either
- make the backport already now, although #99587 isn't merged yet

or to
- implement the pymc3 fix directly on 20.09 and later forward-port it to master

?
