From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer doesn't build on latest unstable
Date: Fri, 16 Apr 2021 19:08:52 +0000
Message-ID: <119591.c821503709@nixpkgs.nixlore.dev>
In-Reply-To: <119591@nixpkgs.nixlore.dev>
References: <119591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119591#issuecomment-821503709
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nuget upstream has a certificate expired several months ago. It is fixed in .NET SDK 5.0.202 (https://github.com/NuGet/Home/issues/10491#issuecomment-819122398)
So I did a version bump of dotnet in #119456 to fix affected packages including `osu-lazer`.
