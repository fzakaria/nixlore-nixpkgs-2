From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Wed, 15 Jun 2022 14:50:41 +0000
Message-ID: <175358.c1156573852@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1156573852
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gracicot is your failing darwin build x86 or aarch64? If I turn off checks for binaryen on darwin, I can build this PR on x86:

```
$ nix-build $NIXPKGS -A emscripten                
/nix/store/bxbxhh88myrpz54ps4409ql00waw89in-emscripten-3.1.12
```
