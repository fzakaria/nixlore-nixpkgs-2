From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 13:56:33 +0000
Message-ID: <100655.c762266589@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762266589
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're reporting errors like this, please report the whole log message, with some context, so that we can figure out what is happening and why.

That's the problem, though: this _was_ the whole log message. It failed immediately as anything non-shell was called. I will try and reproduce it to get some more info, however.

> Another thing that might help would be to run with `PRESSURE_VESSEL_COPY_RUNTIME_INTO=/path/to/SteamLinuxRuntime_soldier/var`

I will take a look at this, maybe it simplifies things.

> Should be fixed in https://gitlab.collabora.com/vivek/libcapsule/-/merge_requests/44 (but I doubt it matters, because your games are probably using "desktop OpenGL" rather than OpenGL|ES).

About this, you asked me if it mattered for games (forgot to answer before), but I don't really know. I noticed the typo before I got the game to run, I just saw some libraries missing and that led me to it.
