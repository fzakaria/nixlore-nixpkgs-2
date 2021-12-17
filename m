From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_{image,net,mixer}: use pkg-config
Date: Fri, 17 Dec 2021 19:02:25 +0000
Message-ID: <151092.c996964386@nixpkgs.nixlore.dev>
In-Reply-To: <151092@nixpkgs.nixlore.dev>
References: <151092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151092#issuecomment-996964386
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I have zero experience with cross compiling, but just FWIW, I can confirm that:
1. Building a couple of SDL games which depend on the libraries touched by this pull request still works.
2. The analogous SDL2 libraries already use pkg-config in exactly the same way as this pull request suggests for the SDL1 libraries.
