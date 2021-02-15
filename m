From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Mon, 15 Feb 2021 00:50:27 +0000
Message-ID: <98030.c778876292@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-778876292
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll have to look into how to do that.
There is an issue with 3.5.0 where the examples don't compile.
I fix was applied post-3.5.0. I can apply this as a patch if needed.
Instead I disabled the example programs being built (they would be included with the lib which is unnecessary).

It seems however, the examples are the closest thing to tests that raylib has. In that they are not.
Being a graphics library, testing those tends to be quite difficult (I think game studios do image deltas).
I'm not sure if there's anything I can do here, short of adding my own tests to raylib?
