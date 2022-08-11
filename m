From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Thu, 11 Aug 2022 15:42:24 +0000
Message-ID: <179323.c1212163485@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1212163485
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a script to download the launcher and assemble the `tar.gz`. It successfully starts the new launcher, it doesn't pop up a "game crashed" error, but it fails to launch an the opengl window w/mojang logo.

Commits are here: https://github.com/NixOS/nixpkgs/compare/3a11db5f408095b8f08b098ec2066947f4b72ce2...plredmond:nixpkgs:92e8b4bcdee4896470c319bbda472d441df265a9

To reproduce, you run `download.py` inside a local checkout of nixpkgs and then install minecraft from the local checkout of nixpkgs. That said, this doesn't succeed in launching the game, it just gets past the LWJGL/Game Crashed! bug.
