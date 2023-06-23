From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: remove dotnet-specific dependencies
Date: Fri, 23 Jun 2023 20:12:01 +0000
Message-ID: <239236.c1604889312@nixpkgs.nixlore.dev>
In-Reply-To: <239236@nixpkgs.nixlore.dev>
References: <239236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239236#issuecomment-1604889312
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is the best solution, but I can't think of a better alternative.

This is the documented approach when multiple SDKs are needed to build. See docs https://nixos.org/manual/nixpkgs/stable/#packaging-a-dotnet-application, note in `dotnet-sdk` argument.
