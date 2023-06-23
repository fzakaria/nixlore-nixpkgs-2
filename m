From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk: 6.0.410 -> 6.0.411
Date: Fri, 23 Jun 2023 16:53:54 +0000
Message-ID: <239339.c1604549468@nixpkgs.nixlore.dev>
In-Reply-To: <239339@nixpkgs.nixlore.dev>
References: <239339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239339#issuecomment-1604549468
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `BeatSaberModManager` and `fsautocomplete` fail to build now. And `space-station-14-launcher` also doesn't build, even with the changes.

Hmm yeah, I guess updating sdks separaterly breaks packages that depend on several sdk version to build. I'll make a new PR which updates both SDKs at once.
