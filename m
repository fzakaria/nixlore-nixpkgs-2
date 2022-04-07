From: "janstenpickle" <janstenpickle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Thu, 07 Apr 2022 07:26:50 +0000
Message-ID: <167506.c1091178818@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1091178818
X-GitHub-Login: janstenpickle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doesn't seem to affect Sonarr, but that runs under [Mono](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sonarr/default.nix#L19=) instead of the [Dotnet](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/radarr/default.nix#L34=) runtime.
