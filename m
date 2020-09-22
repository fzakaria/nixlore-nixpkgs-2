From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of MSBuild inside the Mono6 package
Date: Tue, 22 Sep 2020 18:18:13 +0000
Message-ID: <95911.c696895177@nixpkgs.nixlore.dev>
In-Reply-To: <95911@nixpkgs.nixlore.dev>
References: <95911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95911#issuecomment-696895177
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the msbuild should only build msbuild with mono dependency, I opened a PR for omnisharp-rosly which depends on both `msbuild` and `mono6`.
Maybe your issue should be fixed if you build `msbuild` and `mono6` on your nix
