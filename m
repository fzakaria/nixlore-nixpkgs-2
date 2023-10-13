From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Fri, 13 Oct 2023 01:02:32 +0000
Message-ID: <259070.c1760611205@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1760611205
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like what they really wanted to do was filter out `fortify` and `format` from the fortran wrapper instead of just removing them from the defaults. And that's fine by me because it would be simpler for us to implement.

From all I can find, `fortify` and `format` aren't really applicable to fortran anyway.
