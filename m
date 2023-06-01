From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request and Build Failure: tube-converter
Date: Thu, 01 Jun 2023 12:26:48 +0000
Message-ID: <234374.c1571961965@nixpkgs.nixlore.dev>
In-Reply-To: <234374@nixpkgs.nixlore.dev>
References: <234374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234374#issuecomment-1571961965
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the manual: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md

`nugetDeps` need to point to a list of nuget dependencies for that project. The manual above contains more info. You need to run `$(nix-build -A <your package attr>.fetch-deps`, it will generate a file you need to pass to `nugetDeps`.
