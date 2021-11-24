From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty terminfo is not available as a separate package
Date: Wed, 24 Nov 2021 19:31:27 +0000
Message-ID: <147215.c978163983@nixpkgs.nixlore.dev>
In-Reply-To: <147215@nixpkgs.nixlore.dev>
References: <147215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147215#issuecomment-978163983
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `kitty.terminfo` is available, it pulls in all of the dependencies of kitty, which are quite big because of OpenGL. It would indeed be better to have a separate terminfo package with minimal dependencies.
When I have some time, I'll see if I can do that.
