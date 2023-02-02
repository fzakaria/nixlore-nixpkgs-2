From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 17:13:26 +0000
Message-ID: <211231.c1414088362@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#issuecomment-1414088362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could however also just disable tests on the overridden derivation to get that penalty out of the way.

That's a good compromise.

> I'm still not 100% convinced on the wrapper versus adding inputs part

The advantage of adding inputs is that it's going to be correct in the future even if `wrapPython`'s logic changes. We also won't have to change the wrapper if files are addded to `poetry`'s `$out/share` or whatever.
