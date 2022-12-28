From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: ensure C++17 support
Date: Wed, 28 Dec 2022 11:28:07 +0000
Message-ID: <207338.c1366582102@nixpkgs.nixlore.dev>
In-Reply-To: <207338@nixpkgs.nixlore.dev>
References: <207338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207338#issuecomment-1366582102
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note the other warning though: always use the same flags for this and the library linking against.

We're already building it with C++17 as the default version used by GCC on `x86_64-linux`, so there is at least a chance that this won't cause a lot of trouble. I'd still be nice to do this only when necessary, i.e. `darwin` and the other platforms that are still on older compilers.
