From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Wed, 11 Mar 2026 15:50:26 +0000
Message-ID: <216655.c4040189010@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-4040189010
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HIP CMake issues described here were fixed, `rocmPackages.clr` has a single `hip-config.cmake` that isn't a broken symlink.
