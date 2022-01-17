From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inklecate: switch to source release
Date: Mon, 17 Jan 2022 22:10:06 +0000
Message-ID: <154991.c1014918689@nixpkgs.nixlore.dev>
In-Reply-To: <154991@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991#issuecomment-1014918689
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I discovered what was wrong: because macOS is increasingly becoming allergic to running unsigned binaries, the dotnet 5.0 sdk didn't produce executable binaries on macOS. The 6.0 sdk reversed that behavior.

The new commit builds correctly for me on both amd64 darwin and linux.
