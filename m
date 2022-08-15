From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 17:11:40 +0000
Message-ID: <182409.c1215407087@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215407087
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setting DOTNET_ROOT does work, but it doesn't seem to find it based on PATH.

Yeah, after investigating for a bit I arrived at the same conclusion, I'm not sure how this could be solved other than hardcoding the .NET 6 SDK as the DOTNET_ROOT env var.
I didn't notice this earlier as I have DOTNET_ROOT set on my profile.
