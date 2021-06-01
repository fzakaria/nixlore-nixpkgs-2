From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build
Date: Tue, 01 Jun 2021 17:45:16 +0000
Message-ID: <125245.c852323802@nixpkgs.nixlore.dev>
In-Reply-To: <125245@nixpkgs.nixlore.dev>
References: <125245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125245#issuecomment-852323802
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From this [file](https://github.com/Warzone2100/warzone2100/blob/master/cmake/FindZIP.cmake#L113) it seems they are looking for p7zip or falling back to zip, if the former is not found. Maybe our zip (which may be wrapped?) tricked the build system into thinking it was p7zip but later fails.
