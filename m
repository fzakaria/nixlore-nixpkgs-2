From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The rust writer is broken on darwin
Date: Fri, 24 Sep 2021 14:19:27 +0000
Message-ID: <126182.c926663855@nixpkgs.nixlore.dev>
In-Reply-To: <126182@nixpkgs.nixlore.dev>
References: <126182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126182#issuecomment-926663855
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding `lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]` to `buildInputs` could also help there.
