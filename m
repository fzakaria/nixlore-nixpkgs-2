From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: fix missing immodules.cache
Date: Thu, 12 May 2022 17:03:37 +0000
Message-ID: <172616.c1125227015@nixpkgs.nixlore.dev>
In-Reply-To: <172616@nixpkgs.nixlore.dev>
References: <172616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172616#issuecomment-1125227015
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like `lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) '' bash code here '';`.

In that case it's only executed when native compilation is done.

For cross it should use the tool that's built for the build platform (the build machine), but I can take care of that later.
