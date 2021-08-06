From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: introduce packages argument
Date: Fri, 06 Aug 2021 13:07:24 +0000
Message-ID: <122180.c894247503@nixpkgs.nixlore.dev>
In-Reply-To: <122180@nixpkgs.nixlore.dev>
References: <122180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122180#issuecomment-894247503
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's perfectly fine to use `stdenv.mkDerivation` for all the use-cases above. `mkShell` is just supposed to be a little sugar on top.
