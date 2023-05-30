From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Tue, 30 May 2023 18:36:08 +0000
Message-ID: <216285.c1568894925@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1568894925
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing I may have missed is allowing overwritting the dotnet-sdk used by the environment. This may be useful to tools like ie. https://github.com/dotnet/interactive.

I'm unsure then if the better approach there is picking up the `dotnet` executable (like `omnisharp-roslyn` currently does - https://github.com/NixOS/nixpkgs/pull/223441) or doing `combineTools`.
