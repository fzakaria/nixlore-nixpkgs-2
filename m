From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Fri, 11 Feb 2022 01:58:40 +0000
Message-ID: <157626.c1035723664@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1035723664
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the alternative way you suggested it seems the wrapper gets placed in `$out/bin/runtimes`

```
result
├── bin
│   └── runtimes
└── lib
    └── formula-dotnet
        ├── Antlr4.Runtime.Standard.dll
        ├── CommandLine.deps.json
        ├── CommandLine.dll
        ├── CommandLine.pdb
        ├── CommandLine.runtimeconfig.json
        ├── Core.dll
        ├── Core.pdb
        ├── Microsoft.Z3.dll
        └── runtimes
            ├── macos
            │   └── native
            │       └── libz3.dylib
            ├── ubuntu-x64
            │   └── native
            │       └── libz3.so
            └── win-x64
                └── native
                    └── libz3.dll
```
