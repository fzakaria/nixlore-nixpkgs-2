From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use disallowedRequisites to check forbidden requisites
Date: Fri, 15 Apr 2022 22:57:37 +0000
Message-ID: <168590.c1100455895@nixpkgs.nixlore.dev>
In-Reply-To: <168590@nixpkgs.nixlore.dev>
References: <168590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168590#issuecomment-1100455895
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages built:

Hrm, that doesn't sound right.  This PR should cause absolutely everything to rebuild.

Is there some way to get nixpkgs-review to not hide the build logs from me?  This is the main reason I'm not in the habit of using it.

A lot of my PRs are world-rebuilding things, and wasting ~6 hours build time because it was doing the wrong thing or doomed to fail is no fun.  I can usually tell by watching `nix-build` or `nix build -L` if things have gone off-course.
