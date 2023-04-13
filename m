From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Thu, 13 Apr 2023 18:04:46 +0000
Message-ID: <226049.c1507402891@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1507402891
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildBazelPackage also seems to be rather incompatible with remote execution

Are you referring to accommodating remote builds (if I understood https://github.com/NixOS/nixpkgs/issues/225074#issuecomment-1499802768 correctly, "execution" is the Bazel term for a build) using Bazel, rather than Nix? Remote builds sounds like something you're better off accomplishing using Nix than Bazel, does it not?

> It will be superceded by bzlmod, a new package management system that rather similar to Nix Flakes.

That sounds interesting, I haven't heard of it! Do you know what is going to be the situation with substituting Nix-managed dependencies in place of ones pinned by Bazel with the introduction of bzlmod? There probably are different opinions, but I think that ideally we'd want Bazel respect the "dependency injection" workflow similar to that of CMake

> bazel-wrapper

I think I understand from "Technical Details" what is needed to prepare a container for Bazel to run in.
What I fail to grasp is what the bazel-wrapper for Bazel to be run within Nix builds should do?

_I may have misunderstood your entire post. If you begin to feel like I did, feel free to reply as if I were 5_

EDIT: I'm now looking up what RBE is and looking back at tensorflow build times 🙈
