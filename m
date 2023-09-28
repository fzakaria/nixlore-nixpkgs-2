From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Thu, 28 Sep 2023 02:32:58 +0000
Message-ID: <257752.c1738351988@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1738351988
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's apple clang's issue. `std::make_shared` sometimes don't work. I will patch the release and try to make a 2.0.1.
