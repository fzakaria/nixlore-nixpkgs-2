From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mono 6.10 (existing mono is 6.0, outdated)
Date: Sun, 12 Jul 2020 08:07:14 +0000
Message-ID: <92984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92984
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this as I'm hitting various issues while trying to build an existing .Net project on NixOS 20.03, such as:

- `The current .NET SDK does not support targeting .NET Core 3.1`
- `The SDK resolver "Microsoft.DotNet.MSBuildSdkResolver" failed to run`
- `[CS0012] The type 'Object' is defined in an assembly that is not referenced. You must add a reference to assembly 'netstandard, Version=2.0.0.0, Culture=neutral, PublicKeyToken=cc7b13ffcd2ddd51'`

and it seems at least one of them has been fixed since mono 6.0.

(The .Net project has no issues being built in other distros, such as Ubuntu, and is also fine on MacOS)

tangentially related? #39216

---

**Project description**
> Sponsored by Microsoft, Mono is an open source implementation of Microsoft's .NET Framework based on the ECMA standards for C# and the Common Language Runtime
https://www.mono-project.com/docs/about-mono/releases/6.10.0/

**Metadata**

* homepage URL: https://www.mono-project.com/
* source URL: https://github.com/mono/mono
* license: [several?](https://github.com/mono/mono/blob/master/LICENSE)
* platforms: linux (+others?)

Existing package: <https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/mono>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92984
