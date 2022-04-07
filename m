From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Thu, 07 Apr 2022 14:52:59 +0000
Message-ID: <167506.c1091840292@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1091840292
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like *arr services like to use the latest dotnet core versions.  Since they seem to only test with and use dotnet I think we should stick with that.  Converting the *arr services to use [dotnet-runtime](https://search.nixos.org/packages?channel=21.11&from=0&size=50&sort=relevance&type=packages&query=dotnet-runtime) should keep it up to date.

Edit: mono support was dropped https://github.com/Radarr/Radarr/commit/cc572729ff0ce6585f6737c5e4dbd692c2b18fa6
