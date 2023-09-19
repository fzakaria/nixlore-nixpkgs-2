From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMavenPackage: add offline build feature flag
Date: Tue, 19 Sep 2023 14:22:40 +0000
Message-ID: <255243.c1725708560@nixpkgs.nixlore.dev>
In-Reply-To: <255243@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243#issuecomment-1725708560
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank @figsoda Now that I think about it: It would probably make even more sense to refactor the `mvn depedencies:go-offline` command into a fetcher analogously to the [fetchCargoTarball](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#vendoring-of-dependencies-vendoring-of-dependencies) fetcher.

Edit: I quickly drew up a pull request with that idea here https://github.com/NixOS/nixpkgs/pull/256176 so you can better understand what I mean.
