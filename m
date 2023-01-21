From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dqlite: 1.9.0 -> 1.13.0
Date: Sat, 21 Jan 2023 17:41:40 +0000
Message-ID: <211803.c1399296827@nixpkgs.nixlore.dev>
In-Reply-To: <211803@nixpkgs.nixlore.dev>
References: <211803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211803#issuecomment-1399296827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test fails:

```
Running test suite with seed 0xae7243ea...
UvFsCheckDir/exists                                         [ OK    ] [ 0.00001578 / 0.00001483 CPU ]
UvFsCheckDir/doesNotExist                                   [ ERROR ]
Error: Test marked TODO, but was successful.
UvFsCheckDir/permissionDenied                               [ SKIP  ]
UvFsCheckDir/notDirPrefix                                   [ OK    ] [ 0.00004490 / 0.00004381 CPU ]
UvFsCheckDir/notDir                 
```
