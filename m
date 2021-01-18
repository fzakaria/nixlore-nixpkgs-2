From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 14:12:16 +0000
Message-ID: <100655.c762275417@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762275417
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind that, I just tested without explicit linker calls and _now_ it works.

¯\\\_(ツ)\_/¯

Guess the issue was something else.

> Are you using the verbose mode?

I was using only PRESSURE_VESSEL_VERBOSE, will try with STEAM_LINUX_RUNTIME_VERBOSE to see if more helpful logs pop up.

I will try and remove the executable finding logic too, I guess that's unnecessary now.
