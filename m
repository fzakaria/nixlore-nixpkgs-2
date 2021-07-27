From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpodder: Crash and coredump when trying to import OPML file
Date: Tue, 27 Jul 2021 16:49:52 +0000
Message-ID: <131558.c887670771@nixpkgs.nixlore.dev>
In-Reply-To: <131558@nixpkgs.nixlore.dev>
References: <131558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887670771
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah but gtk3 is already in `propagatedBuildInputs` so something is off here with `wrapGAppsHook`
