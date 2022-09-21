From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: Fix STEP format support
Date: Wed, 21 Sep 2022 11:47:42 +0000
Message-ID: <191824.r1115272871@nixpkgs.nixlore.dev>
In-Reply-To: <191824@nixpkgs.nixlore.dev>
References: <191824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191824#pullrequestreview-1115272871
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this also changed those attributes for the `super-slicer` packages. While I haven't build it yet, I expect the postFixup step to fail for super-slicer, as the binary has a different name.

Has the library to be in `bin`? I guess that it is installed there by the upstream install script, but is it actually dynamically loaded from there during STEP imports or does it look in the typical paths like LD_LIBRARY_PATHS?
