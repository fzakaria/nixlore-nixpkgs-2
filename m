From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 30 Jul 2023 20:01:30 +0000
Message-ID: <186462.c1657253351@nixpkgs.nixlore.dev>
In-Reply-To: <186462@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#issuecomment-1657253351
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late answer. I've taken into account your remarks. To make this PR compiles again, some changes have been introduced in the kent package:
    - postPatch was running in a loop
    - relative paths are used instead of NIX_BUILD_TOP
    - the upstream patch is only needed for kent 335

Both kent and Bio-BigFile compile.
