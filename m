From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 19:16:04 +0000
Message-ID: <193033.c1262709668@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#issuecomment-1262709668
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `LC_ALL` has already been used in combination with `sort` since [this commit](https://github.com/NixOS/nixpkgs/pull/162187/commits/bbcb7d3d34ca5ea620740184eea9db61e4b84f8b#diff-895a38210519585e536780762daa447ce10771e91be5363fc5b083be88002b6bR25) so I do indeed think its required. If just the environment variable is enough with `*`s pattern matching that seems fine to me.

Also, mind adding how to use `systemToDotnetRid` to the documentation now that so many packages use it? Forgot about that before it seems.
