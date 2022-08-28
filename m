From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyjson5: remove duplicate package, python310Packages.json5: 0.9.6 -> 0.9.9
Date: Sun, 28 Aug 2022 14:16:01 +0000
Message-ID: <188601.c1229468468@nixpkgs.nixlore.dev>
In-Reply-To: <188601@nixpkgs.nixlore.dev>
References: <188601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188601#issuecomment-1229468468
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 I'm getting

```
FAILED tests/lib_test.py::TestDumps::test_object_roundtrip - hypothesis.error...
```

for `json5` on python 3.9 & 3.10. This might be timeout-related.
