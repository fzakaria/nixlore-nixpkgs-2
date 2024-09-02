From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Mon, 02 Sep 2024 21:36:20 +0000
Message-ID: <210018.c2325319363@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-2325319363
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh, that could indeed be what's happening here; I do have my steam library symlinked to `/Volumes/Games/`. That has recently caused a super weird edge-case with SteamVR too, so I might look into solving this via bind-mounts instead.
