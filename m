From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: 0.5.16 -> 0.5.17
Date: Thu, 16 Mar 2023 19:19:44 +0000
Message-ID: <221519.c1472612328@nixpkgs.nixlore.dev>
In-Reply-To: <221519@nixpkgs.nixlore.dev>
References: <221519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221519#issuecomment-1472612328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build fails with
```
fatal error: 'AudioUnit/AudioUnit.h' file not found
```
while compiling coreaudio-sys.

EDIT: solved by adding `rustPlatform.bindgenHook`
