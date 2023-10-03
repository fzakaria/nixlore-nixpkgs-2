From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 5.3.1 -> 6.0.1
Date: Tue, 03 Oct 2023 12:36:46 +0000
Message-ID: <258376.c1744880095@nixpkgs.nixlore.dev>
In-Reply-To: <258376@nixpkgs.nixlore.dev>
References: <258376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258376#issuecomment-1744880095
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, @r-ryantm and @cafkafk! I recently found out that recyclarr has been included in `nixpkgs` for the past three months. I've been running it on a NixOS machine using my own custom overlay and didn't notice until I decided to upstream my work yesterday.
> 
> The key difference in my version is the utilization of the `buildDotnetModule` builder instead of directly downloading and patching the binary. While I haven't tested this extensively on architectures other than x64, [I wanted to share my changes here for consideration](https://github.com/NixOS/nixpkgs/compare/master...aldoborrero:nixpkgs:feat/recyclarr-with-build-dotnet-module).

I'm pretty sure @r-ryantm is a bot, and I'm just a bypassing reviewer, you'd wanna talk with the package maintainer about this, @josephst.

Also that conversation probably wouldn't block merging this update?
