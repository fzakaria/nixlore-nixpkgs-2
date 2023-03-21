From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Tue, 21 Mar 2023 00:43:08 +0000
Message-ID: <221716.c1477133949@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1477133949
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My phone crashed trying to load the commit diff, so I'll just have to trust that it's sane.

I just want to say that I know lang2nix work is rough, particularly in Nixpkgs and Hydra where IFD isn't permitted and flake inputs are off the table of discussion. So I appreciate the legwork you put in here to make this work, I know it's a struggle.

Just for clarity and since I can't view the diff, does this check in cargo locks or some other FOD info? Or does it still rely on IFD?

Also I want to voice support for some type of automated external repos that maintain locks for various lang2nix tools, which I think is the right "long term solution" to this category of maintenance.
