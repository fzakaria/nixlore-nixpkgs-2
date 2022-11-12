From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 0.8.1.2135 -> 1.0.2.2592
Date: Sat, 12 Nov 2022 10:31:01 +0000
Message-ID: <192888.c1312449227@nixpkgs.nixlore.dev>
In-Reply-To: <192888@nixpkgs.nixlore.dev>
References: <192888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192888#issuecomment-1312449227
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since .NET Core is now used, it would be a good idea to refactor this package into a source-built one, using `buildDotnetModule`.

I took some stabs at doing this, it wasn't trivial in any way... I agree that it would be ideal and it's also something we should try to do. However, it shouldn't be a blocker for updates.
