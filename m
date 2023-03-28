From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tracy
Date: Tue, 28 Mar 2023 01:33:58 +0000
Message-ID: <223469.c1486081416@nixpkgs.nixlore.dev>
In-Reply-To: <223469@nixpkgs.nixlore.dev>
References: <223469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223469#issuecomment-1486081416
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested that adding pkgs.darwin.apple_sdk.frameworks.UniformTypeIdentifiers fixes the build. I can probably also do the PR :)
