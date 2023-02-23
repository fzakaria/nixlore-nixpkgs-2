From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Thu, 23 Feb 2023 14:29:52 +0000
Message-ID: <217587.c1441892973@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#issuecomment-1441892973
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Darwin and haven't used anything .NET for quite some time…

It looks like there is no from-source build of .NET in Nixpkgs, am I right? Patching binaries to put a longer path to the store copy of ICU doesn't sound like a good time, so just disabling ICU sounds reasonable.
