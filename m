From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Wed, 16 Feb 2022 10:21:11 +0000
Message-ID: <136166.r884294899@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#pullrequestreview-884294899
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't like that we bloat the closure with another ffmpeg but that seems to be the only option until we're able to reference just the library part of ffmpeg that doesn't depend on SDL.
