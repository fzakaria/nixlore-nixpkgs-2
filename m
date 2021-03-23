From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of MSBuild inside the Mono6 package
Date: Tue, 23 Mar 2021 07:47:31 +0000
Message-ID: <95911.c804692169@nixpkgs.nixlore.dev>
In-Reply-To: <95911@nixpkgs.nixlore.dev>
References: <95911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95911#issuecomment-804692169
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me things still don't work. I tried building an environment with:

```
nix-shell -I nixpkgs=. -p msbuild mono6 dotnet-sdk_5
```

and then feeding the paths to msbuild, mono and dotnet to Jetbrains Rider but the latter sends me weird error messages. I don't have any problem when installing mono with Snap in a Fedora workstation.
