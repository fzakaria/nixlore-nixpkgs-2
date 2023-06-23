From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.410 -> 6.0.411, dotnet-sdk_7: 7.0.304 -> 7.0.305
Date: Fri, 23 Jun 2023 18:35:02 +0000
Message-ID: <239426.c1604693874@nixpkgs.nixlore.dev>
In-Reply-To: <239426@nixpkgs.nixlore.dev>
References: <239426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239426#issuecomment-1604693874
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What led you to update the space-station-14-launcher deps, and how did you do it? I ask because I'm currently writing a helper to run all the `fetch-deps`.

The build fails if the `deps.nix` isn't updated due to some .NET dependencies with versions that depend on the .NET SDK.
The issue is tracked here: https://github.com/NixOS/nixpkgs/issues/237779
