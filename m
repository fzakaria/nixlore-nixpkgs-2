From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Sun, 01 May 2022 19:10:08 +0000
Message-ID: <149601.c1114312309@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1114312309
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the assumption is that having `SDL2.dev` in buildInputs should bring the `libSDL2main.a` should bring the needed library onto the view of cmake, or do i interpret that wrong? (sorry still learning... :smile: )
At least for the linked PR for S25rttr that does result in failing cmake to find the SDL2Main version. If thats the true reason i can not tell.
