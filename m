From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Tue, 16 Aug 2022 14:21:04 +0000
Message-ID: <182409.c1216705393@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1216705393
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not against that, but it would be nice if you could just add `[ omnisharp-roslyn sdk_7_0 ]` to the dependencies (e.g. in a shell.nix) and have it work.
> 
> Perhaps we can leave that for future work.

Yeah, it would indeed be nice if that could work, the issue is that as we saw, it won't run with only sdk_7_0, it needs the combined sdk_6_0 and sdk_7_0, but yeah I'm not really a fan of having to set `DOTNET_ROOT` too, it's a bit obscure and would need proper documentation

However as it is the already existing behavior for the program I'm not sure how obscure it'd be
