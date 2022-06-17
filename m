From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet-sdk: 6.0.300 -> 6.0.301
Date: Fri, 17 Jun 2022 10:22:55 +0000
Message-ID: <177991.rc899986772@nixpkgs.nixlore.dev>
In-Reply-To: <177991.rc899964515@nixpkgs.nixlore.dev>
References: <177991@nixpkgs.nixlore.dev> <177991.rc899964515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177991#discussion_r899986772
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/deps.nix b/pkgs/development/tools/omnisharp-roslyn/deps.nix
> @@ -65,26 +65,26 @@
>    }

This would require moving omnisharp-roslyn to `buildDotnetModules`. It's pretty tricky hovewer, since it uses non-nuget package sources, and requires their `url` to be preserved.

Luckily, I started work on this in a separate pull request :) - https://github.com/NixOS/nixpkgs/pull/178004
