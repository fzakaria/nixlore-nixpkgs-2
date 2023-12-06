From: "mohnishkodnani" <mohnishkodnani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Wed, 06 Dec 2023 20:53:24 +0000
Message-ID: <211321.c1843673172@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-1843673172
X-GitHub-Login: mohnishkodnani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also getting these types of errors on M1 Apple for vscode-lldb extension.
```            "lldb::SBAddress::GetLoadAddress(lldb::SBTarget const&) const", referenced from:
                ___cpp_closure_2009449855547362320 in liblldb-4ba65748c70bee9a.rlib(fdcb4320a650e554-cpp_closures.>
            "lldb::SBValue::IsSynthetic()", referenced from:
                ___cpp_closure_15622432981194360367 in liblldb-4ba65748c70bee9a.rlib(fdcb4320a650e554-cpp_closures>
            "lldb::SBInstructionList::GetInstructionAtIndex(unsigned int)", referenced from:
                ___cpp_closure_6565914844347871446 in liblldb-4ba65748c70bee9a.rlib(fdcb4320a650e554-cpp_closures.>
            "lldb::SBBreakpoint::GetLocationAtIndex(unsigned int)", referenced from:
                ___cpp_closure_5306796064114665451 in liblldb-4ba65748c70bee9a.rlib(fdcb4320a650e554-cpp_closures.>
          ld: symbol(s) not found for architecture arm64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)```
