From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Fri, 02 Oct 2020 12:08:20 +0000
Message-ID: <99334.c702697988@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702697988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are closure "tests" which don't have any hard limit IIRC but you can have a look at development of the value over time, e.g.: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.closures.smallContainer.x86_64-linux#tabs-charts  (these take long time to load)  I think they're handy when you need to find what caused a closure size regression.
