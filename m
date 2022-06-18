From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Sat, 18 Jun 2022 15:26:59 +0000
Message-ID: <178123.c1159483531@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159483531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that the package sets `LD_LIBRARY_PATH` I think the fix would be to have this LD_LIBRARY_PATH unset when calling ffmpeg. Maybe override the ffmpeg package with a wrapper that does that and see if it helps.
