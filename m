From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: init at 2021-03-12
Date: Tue, 13 Apr 2021 12:00:06 +0000
Message-ID: <118807.c818679295@nixpkgs.nixlore.dev>
In-Reply-To: <118807@nixpkgs.nixlore.dev>
References: <118807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118807#issuecomment-818679295
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NSGL: Failed to find a suitable pixel format`

Looking at [`glew`](https://github.com/NixOS/nixpkgs/blob/a73020b2a150322c9832b50baeb0296ba3b13dd7/pkgs/development/libraries/glew/default.nix#L18) (package builds a static version), maybe adding `OpenGL` on Darwin would help?
