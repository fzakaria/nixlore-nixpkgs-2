From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Sat, 19 Jul 2025 13:35:07 +0000
Message-ID: <170443.c3092355478@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#issuecomment-3092355478
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@griffi-gh I can't use .fetch-deps  see https://github.com/NixOS/nixpkgs/pull/170443#issuecomment-1110086051 

Someone know how cdn-deps is generated ? Because, i think it's use as workaround to avoid run "./Engine/Binaries/DotNET/GitDependencies/linux-x64/GitDependencies". Because it need network access

I got this logs 

```
> MSBuild version 17.8.27+3ab07f0cf for .NET
       > /nix/store/n8ghp59l3nh9sbkzwljgh085hq3jvh07-dotnet-sdk-8.0.117/share/dotnet/sdk/8.0.117/NuGet.targets(156,5): error : Unable to load the service index for source https://api.nuget.org/v3/index.json. [/build/UnrealEngine-5.6.0-release/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj]
       > /nix/store/n8ghp59l3nh9sbkzwljgh085hq3jvh07-dotnet-sdk-8.0.117/share/dotnet/sdk/8.0.117/NuGet.targets(156,5): error :   Resource temporarily unavailable (api.nuget.org:443) [/build/UnrealEngine-5.6.0-release/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj]
       > /nix/store/n8ghp59l3nh9sbkzwljgh085hq3jvh07-dotnet-sdk-8.0.117/share/dotnet/sdk/8.0.117/NuGet.targets(156,5): error :   Resource temporarily unavailable [/build/UnrealEngine-5.6.0-release/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj]
```
