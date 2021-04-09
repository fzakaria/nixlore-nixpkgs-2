From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Fri, 09 Apr 2021 20:03:03 +0000
Message-ID: <107241.c816936535@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-816936535
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/f4814/nixpkgs/commit/1024e0c4db9bdccf4ca7c4a8afe18449cd164e9a seems to fix the infinite recursion problem. However with this cross compiling fails while building x86_64-apple-darwin-binutils.
