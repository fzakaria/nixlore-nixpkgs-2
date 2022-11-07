From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision of dotnet-sdk and dotnet-runtime
Date: Mon, 07 Nov 2022 10:16:07 +0000
Message-ID: <199413.c1305387339@nixpkgs.nixlore.dev>
In-Reply-To: <199413@nixpkgs.nixlore.dev>
References: <199413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199413#issuecomment-1305387339
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I install unstable.dotnet-sdk, it only installs dotnet-runtime-6.0.5

, but if I install unstable.dotnet-runtime, it installs dotnet-runtime-6.0.10

I have a collision if I install both: 

ref: https://discourse.nixos.org/t/omnisharp-from-unstable-net-6-0-10-was-not-found/23034
