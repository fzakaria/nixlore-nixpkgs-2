From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc10: build is not deterministic
Date: Thu, 11 Feb 2021 23:24:01 +0000
Message-ID: <108475.c777862272@nixpkgs.nixlore.dev>
In-Reply-To: <108475@nixpkgs.nixlore.dev>
References: <108475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108475#issuecomment-777862272
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#445 introduced the "profiledCompiler" flag for gcc.
This enabled the `profiledbootstrap` stage described here: https://gcc.gnu.org/install/build.html#Building-with-profile-feedback

#445 last comments are quite explicit about determinism vs performance.
