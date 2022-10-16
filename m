From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: fix cross-compilation
Date: Sun, 16 Oct 2022 20:32:29 +0000
Message-ID: <192661.c1280051349@nixpkgs.nixlore.dev>
In-Reply-To: <192661@nixpkgs.nixlore.dev>
References: <192661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192661#issuecomment-1280051349
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.aarch64-multiplatform.libphonenumber

I really doubt that gtest belongs in buildInputs, maybe it should be listed in checkInputs?
