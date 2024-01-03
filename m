From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 03 Jan 2024 14:20:59 +0000
Message-ID: <190129.c1875446594@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1875446594
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood hey, sorry to pop up out of nowhere, but I'd like to suggest we use .NET 8 as the first source build since it has full source build support for every single release and it seems most linux distros will be using that (.NET 6's was mostly a beta and I'm not sure if we'll be able to reuse the infra you're creating for it for later .NETs)
