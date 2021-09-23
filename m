From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Thu, 23 Sep 2021 04:57:00 +0000
Message-ID: <138783.c925507182@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-925507182
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something maybe like the following
> `wrapProgram $out/bin/dracket --prefix LD_LIBRARY_PATH : ${xorg.libX11}/lib`
> (maybe the dev output should be used, not sure)

Did you try the dev output? 

You may have seen it already, but I did find a structurally similar mention in https://github.com/racket/math/ issues/20 (intentionally breaking link to avoid notifying all of them) that was solved with a dev output.
