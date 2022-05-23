From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 21:03:58 +0000
Message-ID: <120479.c1135136037@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135136037
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the safest way to proceed is to change the current commit to rename the package to `manimce`, and then add a separate commit that deletes the old `manim` and renames `manimce` to `manim`. Then this should be ready to merge, and one of the commits can be easily reverted separately if the maintainer disagrees about the decision. Typically I'd say we should wait a bit for a reply, but the ping in https://github.com/NixOS/nixpkgs/pull/120479#discussion_r787755127 happened four months ago and this PR has been in queue for a long time. Note that NixOS 22.05 already branched off, so stable users wouldn't be affected by this.
