From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-language-server: fails to build on macOS
Date: Mon, 17 Aug 2020 08:54:56 +0000
Message-ID: <95664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95664
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure what's the cause, perhaps something to do with .NET.

```
[/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Threading.Tasks 4.0.11 depends on Microsoft.NETCore.Targets (>= 1.0.1) but Microsoft.NETCore.Targets 1.0.1 was not found. An approximate best match of Microsoft.NETCore.Targets 1.1.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Xml.XDocument 4.0.11 depends on System.Diagnostics.Tools (>= 4.0.1) but System.Diagnostics.Tools 4.0.1 was not found. An approximate best match of System.Diagnostics.Tools 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Xml.ReaderWriter 4.0.11 depends on System.IO.FileSystem (>= 4.0.1) but System.IO.FileSystem 4.0.1 was not found. An approximate best match of System.IO.FileSystem 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Xml.ReaderWriter 4.0.11 depends on System.IO.FileSystem.Primitives (>= 4.0.1) but System.IO.FileSystem.Primitives 4.0.1 was not found. An approximate best match of System.IO.FileSystem.Primitives 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Linq.Expressions 4.1.0 depends on System.Reflection.Emit.Lightweight (>= 4.0.1) but System.Reflection.Emit.Lightweight 4.0.1 was not found. An approximate best match of System.Reflection.Emit.Lightweight 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Runtime.InteropServices 4.1.0 depends on System.Runtime.Handles (>= 4.0.1) but System.Runtime.Handles 4.0.1 was not found. An approximate best match of System.Runtime.Handles 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj : warning NU1603: System.Xml.ReaderWriter 4.0.11 depends on System.Threading.Tasks.Extensions (>= 4.0.0) but System.Threading.Tasks.Extensions 4.0.0 was not found. An approximate best match of System.Threading.Tasks.Extensions 4.3.0 was resolved. [/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/PLS.sln]
  Restore completed in 1.46 sec for /private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python-language-server-2020-06-19.drv-0/source/src/Parsing/Test/Microsoft.Python.Parsing.Tests.csproj.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95664
