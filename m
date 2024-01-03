From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: using nuget packages with native binaries in them
Date: Wed, 03 Jan 2024 12:09:35 +0000
Message-ID: <181373.c1875274770@nixpkgs.nixlore.dev>
In-Reply-To: <181373@nixpkgs.nixlore.dev>
References: <181373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181373#issuecomment-1875274770
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(...The note was removed in https://github.com/NixOS/nixpkgs/commit/ab466279f2f85293341206aa37b70ce541ce0f17.)

But point 2) of the OP (`dotnet` from profile or `mkShell`, no `buildDotnetModule`) doesn't seem to have been addressed. I'm still getting `[...] line 2: .../ilc: cannot execute: required file not found` when adding `<PublishAot/>`. Is it not feasible to implement it for that scenario?
