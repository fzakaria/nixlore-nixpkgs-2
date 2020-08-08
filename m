From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some builds fail with invalid gcc flag "-Xarch_x86_64" (Linux+CMake+PCH)
Date: Sat, 08 Aug 2020 10:44:02 +0000
Message-ID: <94905.c670866680@nixpkgs.nixlore.dev>
In-Reply-To: <94905@nixpkgs.nixlore.dev>
References: <94905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94905#issuecomment-670866680
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess a quick workaround might be to only add the `CMAKE_OSX_*` variables (especially `CMAKE_OSX_ARCHITECTURES`) on macOS builds?

And according to https://cmake.org/cmake/help/latest/variable/CMAKE_OSX_ARCHITECTURES.html it should also be a CMake bug as it states:
> This variable is ignored on platforms other than Apple.
