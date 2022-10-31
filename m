From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Mon, 31 Oct 2022 17:44:22 +0000
Message-ID: <189804.c1297448439@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1297448439
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ignoring the question regarding opening a new issue]

I'll be honest here: My "fix" that closed this issue was more of a "x changed *somehow*" + "x doesn't seem to be needed here" -> "let's remove x" (x being neovim's ex mode). Unfortunately I did not (and do not) understand which change in ex mode caused the original error to surface (and the (neo)vim changelogs have not been particularly helpful for me to grasp the changes made). So my fix may very well just have hid the underlying problem :( And I have no idea what that problem is.
