From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Sat, 28 May 2022 18:33:53 +0000
Message-ID: <94555.c1140310996@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-1140310996
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand what's going on here; is `::` illegal in CMake `add_library()` syntax and Conan makes it legal somehow? Or is this just a very bad error message for CMake not finding a required dependency?

I figured it out now, apparently the 5.0 release tag of `curaengine` does not work and this commit is needed:

https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
