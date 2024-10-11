From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses incorrect target triple when building IR/bitcode
Date: Fri, 11 Oct 2024 08:27:25 +0000
Message-ID: <259386.c2406896692@nixpkgs.nixlore.dev>
In-Reply-To: <259386@nixpkgs.nixlore.dev>
References: <259386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259386#issuecomment-2406896692
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. Instead of using the Clang wrapper, I decided it's much easier to use the underlying Clang binary directly and supply things like the resource dir manually. It works around various bugs in the wrapper like this one.
