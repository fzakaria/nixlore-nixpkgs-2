From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problem building alacritty
Date: Mon, 03 Jan 2022 15:58:35 +0000
Message-ID: <153304.c1004187716@nixpkgs.nixlore.dev>
In-Reply-To: <153304@nixpkgs.nixlore.dev>
References: <153304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153304#issuecomment-1004187716
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of commits that caused the breakage is [here](https://hydra.nixos.org/api/scmdiff?rev2=ee16e9c9274cdf43d07f5e01c1aef54954f2681e&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev1=dad7a0fd1a1b6ab257ba0b212077324a97dbeaa7&type=git&branch=).  I see that `rustc` was updated, maybe a compiler regression?  I'm currently bisecting to see which commit caused the issue.
