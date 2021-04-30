From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfig: fix static windows build
Date: Fri, 30 Apr 2021 13:45:28 +0000
Message-ID: <120973.c830106167@nixpkgs.nixlore.dev>
In-Reply-To: <120973@nixpkgs.nixlore.dev>
References: <120973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120973#issuecomment-830106167
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, like adding an input `doCheck ? with stdenv.hostPlatform; isWindows && isStatic` and then just having `inherit doCheck;` in the derivation? Or should the input be called something else like `buildTests`, since it's not just controlling the `doCheck` variable?
