From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Sat, 06 Aug 2022 00:37:18 +0000
Message-ID: <101229.c1207106535@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1207106535
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to push the use of `apple_sdk_11_0` more broadly or should we only use it when necessary? I ask because some derivations might build with either one, if we want to flip the default stdenv to use `apple_sdk_11_0` eventually I'll start peppering `apple_sdk_11_0` as I happen upon them, but if `apple_sdk_11_0` is still a bit of a work in progress and we want to keep more flexibility in making changes to it in non-compatible ways I'll hold off.
