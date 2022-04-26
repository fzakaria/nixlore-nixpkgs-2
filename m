From: "LunaTheFoxgirl" <LunaTheFoxgirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inochi2D: do not publish in-repo with branding
Date: Tue, 26 Apr 2022 11:49:39 +0000
Message-ID: <170315.c1109698672@nixpkgs.nixlore.dev>
In-Reply-To: <170315@nixpkgs.nixlore.dev>
References: <170315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170315#issuecomment-1109698672
X-GitHub-Login: LunaTheFoxgirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my country of juristiction (Denmark) you automatically have copyright and trademark to the creations you make and name -- as long as the trademark is not already taken by an other thing in the similar domain.

In the case of Inochi2D all the source code is open and it will run without the branding assets. But the branding assets belongs to the Inochi2D project and may only be used with our permission. We only plan to officially support AppImage as a package format on Linux.

To ease package maintainers work I'll be pushing a default build config that builds a barebones version of Inochi2D sub-projects without any branding assets, example models, etc.
As for Inochi2D itself the reason I don't want the library packaged is because there's a general misunderstanding with how D libraries work which often causes instability for software when distro repos try to package it. If you try to package a D library externally from the dub package database you will get a library that will conflict with any app trying to use it. As you will end up getting 2 D runtimes and 2 garbage collectors running in the same app fighting over which one's version of "the world" is correct.

So far the toxicity of the NixOS community has shown itself clearly to me, I am more or less done with making issues here.
