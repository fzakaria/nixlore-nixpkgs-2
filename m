From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Thu, 07 Apr 2022 06:38:18 +0000
Message-ID: <167506.c1091134892@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1091134892
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue seems to affect prowlarr.  It might affect other *arr as well.

Edit: Looks like updating to master doesn't fix prowlarr.  Maybe this is because it is using dotnet core instead of mono.  I'll investigate more later.
