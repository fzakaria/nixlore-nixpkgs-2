From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: vignette
Date: Fri, 29 Oct 2021 16:24:48 +0000
Message-ID: <128704.c954879414@nixpkgs.nixlore.dev>
In-Reply-To: <128704@nixpkgs.nixlore.dev>
References: <128704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128704#issuecomment-954879414
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vignette is releasing in two days, I'm currently attempting to package it, but i'm having a few problems with the dotnet runtime.

Specifically:
```
Error:
  An assembly specified in the application dependencies manifest (Vignette.deps.json) was not found:
    package: 'runtimepack.Microsoft.NETCore.App.Runtime.linux-x64', version: '5.0.10'
    path: 'Microsoft.CSharp.dll'
```

I've DMed @oxalica about it since I'm basically ripping off their osu-lazer package. But I'm glad to take some direction from other places as well!

For current progress see https://github.com/dali99/nixpkgs/tree/vignette

I'm not at all familiar with .NET however so I'm probably not the best for this
