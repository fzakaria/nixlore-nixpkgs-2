From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Thu, 10 Oct 2024 12:43:02 +0000
Message-ID: <248650.c2404986689@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-2404986689
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any examples of something pointing at a directory? I thought it would always be either a solution or project file.

not in the nixpkgs AFAIK, but there are  lists like this
https://github.com/NixOS/nixpkgs/blob/625857e854b58757a9df4f049343d0c8edd433b3/pkgs/applications/science/logic/dafny/default.nix#L45-L52

which could be reduced to 
```
projectFile = [
    "Source/Dafny"
    "Source/DafnyRuntime"
    "Source/DafnyLanguageServer"
  ];
```

> Perhaps it would be better to reverse the check and do it when the target is _not_ a solution?

That makes s lot of sense actually
