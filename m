From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: using nuget packages with native binaries in them
Date: Mon, 22 May 2023 13:30:30 +0000
Message-ID: <181373.c1557227433@nixpkgs.nixlore.dev>
In-Reply-To: <181373@nixpkgs.nixlore.dev>
References: <181373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181373#issuecomment-1557227433
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implement a basic fix for `buildDotnetModule` in https://github.com/NixOS/nixpkgs/pull/233422. This should be enough to build most packages that require this.
