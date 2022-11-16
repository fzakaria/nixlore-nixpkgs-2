From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latexify-py: init at 0.2.0
Date: Wed, 16 Nov 2022 00:22:08 +0000
Message-ID: <201349.c1316073745@nixpkgs.nixlore.dev>
In-Reply-To: <201349@nixpkgs.nixlore.dev>
References: <201349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201349#issuecomment-1316073745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please add `pytestCheckHook` to `checkInputs`.
> 
> When I do so, I hit the following issue which I am unable to fix :-/

Try `cd src` in `preCheck`.
