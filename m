From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 11 Sep 2023 06:26:50 +0000
Message-ID: <254362.c1713244893@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1713244893
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error I currently face:
```
ERROR: /build/source/tensorflow/lite/core/tools/BUILD:63:11: Compiling tensorflow/lite/core/tools/verifier_internal.cc failed: (Exit 1): gcc failed: error executing command /nix/st0
In file included from ./tensorflow/lite/core/tools/verifier_internal.h:25,
                 from tensorflow/lite/core/tools/verifier_internal.cc:16:
./tensorflow/lite/schema/schema_generated.h:26:41: error: static assertion failed: Non-compatible flatbuffers version included
   26 |               FLATBUFFERS_VERSION_MINOR == 1 &&
      |                                         ^
./tensorflow/lite/schema/schema_generated.h:26:41: note: the comparison reduces to '(3 == 1)'
```
