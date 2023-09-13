From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: init at 1.6.4
Date: Wed, 13 Sep 2023 23:18:14 +0000
Message-ID: <255033.c1718433181@nixpkgs.nixlore.dev>
In-Reply-To: <255033@nixpkgs.nixlore.dev>
References: <255033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255033#issuecomment-1718433181
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Castopod is not designed well to separate code, state and configuration. [Some upstream improvements](https://code.castopod.org/adaures/castopod/-/issues/313) [have been pushed](https://code.castopod.org/adaures/castopod/-/commit/7e1a470ba42172eb4c3864ab3652e9f8b55d1ba8), but still [state directory has to be hard-coded at build time](https://github.com/NixOS/nixpkgs/pull/255033/files#diff-1a9b98feed5aa5354e92d3c3049f1d455256b6fc25a5faef13cef57229840050R21).
