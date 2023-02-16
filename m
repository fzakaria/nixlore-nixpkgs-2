From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 16 Feb 2023 12:39:22 +0000
Message-ID: <215316.c1433027023@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1433027023
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake file doesn't even try to run clang-tidy with the gccStdenv (as it doesn't exist, so it silently disables it), but with the Clang stdenv, it'll see that clang-tidy exists, but the binary doesn't actually work because it's not wrapped.
