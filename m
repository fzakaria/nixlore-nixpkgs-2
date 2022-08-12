From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: 1.1.181 -> 1.1.213
Date: Fri, 12 Aug 2022 17:40:41 +0000
Message-ID: <185617.c1213359326@nixpkgs.nixlore.dev>
In-Reply-To: <185617@nixpkgs.nixlore.dev>
References: <185617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185617#issuecomment-1213359326
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, adding it to `runtimeDeps` also works, I didn’t know something like that existed for dotnet packages.

I didn’t bisect it, but guess that https://github.com/Ryujinx/Ryujinx/commit/c5bddfeab8a905ce6c306ffafb079d8550f0b027 is the commit that changed it. It removed the only explicit reference to calling the ffmpeg binary and added what looks like an FFI.
