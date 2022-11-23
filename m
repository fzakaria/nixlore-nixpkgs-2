From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Wed, 23 Nov 2022 19:23:29 +0000
Message-ID: <202572.c1325558760@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1325558760
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have checked the listed packages that depend on .NET Core 3.1:

- `wasabibackend`: if we update it, we'll be able to move it to .NET 6.0
- `alttpr-opentracker`: if we update it, we'll be able to move it to .NET 6.0
- `baget`: **still on .NET Core 3.1 on source** (will block full removal, we'll probably need to mark .NET Core 3.1 with a warning as deprecated or get rid of this package)
- `azure-functions-core-tools`: if we update it, we'll be able to move it to .NET 6.0 (partially in progress at #181126, however still using .NET Core 3.1 to run)
- `inklecate`: if we update it, we'll be able to move it to .NET 6.0
- `python-language-server`: **repo has been archived**, should be removed
