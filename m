From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Wed, 25 Nov 2020 21:56:53 +0000
Message-ID: <101447.c733963622@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-733963622
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vale981 Thank you for testing!
The error in Sphinx seems well-known one with the `typing` package triggered and newer Python where there is built-in version of the library: https://github.com/python/typing/issues/573. I will check if it is from `sagedoc` or `sphinx`.
Regarding `sage-tests`, it eats resources so much and takes hours so it is difficult to say it is a bug or usual run. My machine gets stuck at a different test...
