From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Mon, 13 Mar 2023 06:36:27 +0000
Message-ID: <216285.c1465588925@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1465588925
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, I feel like approach taken by @gbtb is easier to understand as it is using existing functions to build a dotnet package. I'm also thinking that using `dotnet tool install` would ensure better compatibility with `dotnet` in case they would decide to change things somehow. Also would be great to have `dotnet-tools-to-nix` package to parse local `dotnet-tools.json` into nix expression
