From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: "Permission denied to modify the '/nix/store/*-dotnet-sdk-2.1.810/sdk/NuGetFallbackFolder' folder."
Date: Sat, 27 May 2023 09:41:30 +0000
Message-ID: <123444.c1565307922@nixpkgs.nixlore.dev>
In-Reply-To: <123444@nixpkgs.nixlore.dev>
References: <123444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123444#issuecomment-1565307922
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't replicate on recent nixpkgs, seems some dotnet update fixed this problem.

```bash
 ~  $  nix-shell -p dotnet-sdk
 ~  $  dotnet fsi

Microsoft (R) F# Interactive, wersja 12.0.5.0 dla języka F# 6.0
Copyright (C) Microsoft Corporation. Wszelkie prawa zastrzeżone.

Aby uzyskać pomoc, wpisz #help;;

> 
```
