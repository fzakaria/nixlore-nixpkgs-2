From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Tue, 28 Jul 2020 14:56:27 +0000
Message-ID: <93946.c665090058@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#issuecomment-665090058
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I guess the concern was patchelf 0.11 being using on libLLVM?  I did build llvm 9 and 10, and the notes are intact.  I also stepped through the uuid code to verify it gets used.

```
$ readelf -n result-lib/lib/libLLVM-10.so                                                                                                                                                                                                                                                ~/src/nixpkgs

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size       Description
  GNU                  0x00000014       NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: bf824074735a0a4a13681e577d65adc101281359
```
