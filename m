From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include-what-you-use` fails to find standard headers
Date: Thu, 19 Oct 2023 15:35:27 +0000
Message-ID: <189753.c1771234482@nixpkgs.nixlore.dev>
In-Reply-To: <189753@nixpkgs.nixlore.dev>
References: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753#issuecomment-1771234482
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi the instructs say do `CXX=include-what-you-use` so I think cc-wrapper is quite appropriate. I had to use `NIX_DEBUG=1` to get cc-wrapper to split out all the flags I needed just now. That is just a shitter fallback form having a wrapped `include-what-you-use`.
