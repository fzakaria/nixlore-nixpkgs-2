From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Thu, 07 Sep 2023 11:49:57 +0000
Message-ID: <253708.c1710012585@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#issuecomment-1710012585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I also observed the expression for `soapysdr-with-plugins` which is the same as `soapysdr`'s expression, only with different arguments, and it's just a matter of putting extra files in the wrapper derivation's `$out`... @jiegec's solution seems even more elegant. I'd prefer not to trigger a rebuild of all Gnuradio's dependents if possible.
