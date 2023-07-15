From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vintagestory .net 7 experimental build
Date: Sat, 15 Jul 2023 20:09:00 +0000
Message-ID: <243716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243716
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Vintage Story's upstream binary is currently built on .net 4 and the derivation runtime is mono.

Future releases will eventually be built on .net 7
https://www.vintagestory.at/blog.html/news/v1186-stable-security-patch-r360/
> In future, we plan for upcoming 1.19.x and later versions of Vintage Story to be released in .NET 7.0 only, so this .NET 7.0 build can be seen as a sneak preview of that!

A .net 7 experimental build is being released alongside the stable releases since 1.18.6-rc.1
https://info.vintagestory.at/v118-net7

## Technical details
I have started work on a [branch on my fork](https://github.com/GiggleSquid/nixpkgs/tree/pkgs/vintagestory-dotnet7) to include an override in the package to allow for selecting the experimental build.
This comes with laying the foundations in the derivative for supporting dotnet-runtime_7.

Currently my local fork package successfully builds both the .net 4 (mono) and .net 7 builds of the upstream binaries on x86_64-linux (there may be missing runtime libraries in the .net 7 build).

Further work is needed on supporting Windows and Mac on the .net 7 build

## Future
Maybe think about supporting the game server similar to minecraft.

## Notify Maintainers
@Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243716
