From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 06 Apr 2021 19:08:15 +0000
Message-ID: <118000.c814370964@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-814370964
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not trust this PR in its current form. The numerical issues seem to be more than just a few epsilons away. I think there's some kind of issue with the way it's linking against blas/lapack/something else. I'm curious to compare with @ninjin's derivation once it's ready. 

Ultimately I think we should merge the first thing that passes the test suite and then we can clean it up and refactor from there. But right now all of the existing julia versions are rightly marked as broken.
