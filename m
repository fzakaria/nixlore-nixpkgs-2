From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Fri, 12 Jan 2024 20:49:13 +0000
Message-ID: <190129.c1889931839@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1889931839
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER thanks for that.  We should probably add some of that stuff to the smoke-test.

I was meaning to add `publish` `publish --sc` `publish --sc -p:PublishSingleFile=true`, since they hit different parts of the build system.

Maybe also test that the outputs of the smoke test can be run without `dotnet` in build inputs, with the associated `runtime`, etc.
