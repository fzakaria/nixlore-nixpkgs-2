From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Fri, 13 Jan 2023 15:21:15 +0000
Message-ID: <195835.c1382009838@nixpkgs.nixlore.dev>
In-Reply-To: <195835@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#issuecomment-1382009838
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I believe I have completed the requested changes. Thanks for the input!

I added the github user names of those who wanted to be maintainers, but don't we need to also add our information to the `maintainer-list.nix` file? Should that be part of this commit?

Also I had to change the java dependency from jre to openjdk17 because jre is now version 19 which nextflow doesn't like. Is there a better way to do this?
