From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Thu, 19 Jan 2023 07:35:35 +0000
Message-ID: <210062.c1396553172@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1396553172
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs honestly has a weird workflow with the SDKs, most projects use latest SDK with MACOSX_DEPLOYMENT_TARGET being set to the needed minimum supported macOS version.

I wonder why it throws those errors at me thoguh, the code builds just fine outside of nixpkgs, using Xcode cmake generator and AppleClang. Is it possible to build using AppleClang within nixpkgs?
