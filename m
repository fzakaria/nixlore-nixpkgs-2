From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Wed, 09 Mar 2022 14:35:32 +0000
Message-ID: <161298.c1062985058@nixpkgs.nixlore.dev>
In-Reply-To: <161298@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#issuecomment-1062985058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am convinced now that we can slowly introduce binaryWrappers like this. They seem to be solid enough so far and I don't have a better idea to get them more tested and into the wild. If we encounter issues we just revert it and try to fix them.

Let me quickly add a basic test for wrappedRuby to make sure the binary still executes and push it and then we are good to go here.
