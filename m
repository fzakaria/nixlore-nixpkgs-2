From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Sun, 24 Oct 2021 21:48:41 +0000
Message-ID: <142218.c950400654@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-950400654
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISTM that changes in 6cf526c broke `ryujinx` - see the build failure here: https://logs.nix.ci/?key=nixos/nixpkgs.142218&attempt_id=e9de7cf5-8c3b-4c15-9a93-9809371ca14c

```
/build/source/Ryujinx.sln.metaproj : error MSB4126: The specified solution configuration "|Any CPU" is invalid. Please specify a valid solution configuration using the Configuration and Platform properties (e.g. MSBuild.exe Solution.sln /p:Configuration=Debug /p:Platform="Any CPU") or leave those properties blank to use the default solution configuration. [/build/source/Ryujinx.sln]
```

Not sure where the extra `|` is from.
