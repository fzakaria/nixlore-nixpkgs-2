From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Sun, 19 Mar 2023 10:12:25 +0000
Message-ID: <216285.c1475189828@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1475189828
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also a fan of @gbtb's approach. I would just prefer if a generalization would be attempted, ie. put all the common stuff in `buildDotnetTool`, cause now they seems to be a lot of duplication accross similar PRs:

- https://github.com/NixOS/nixpkgs/pull/206407
- https://github.com/NixOS/nixpkgs/pull/221436
- https://github.com/NixOS/nixpkgs/pull/221437

I'm still a bit wary as to the usefulness of this approach (I prefer local `dotnet install` and `.config/dotnet-tools.json`), but I'm fine with that if there's interest for other people.
