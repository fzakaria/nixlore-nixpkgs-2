From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Fri, 05 Mar 2021 11:18:06 +0000
Message-ID: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Perhaps this issue overflows with ambition, but I'd like to propose that we once and for all aim to get the current fully-managed Kubernetes module to live its life separately from nixpkgs. 

My motivation behind this:

- Faster iteration in development of the separated flake in a separated repository
- Iteration on the remaining in-tree _package_ will become decoupled from the module
- Get rid of (as of writing) 149 NixOS-options in nixpkgs
- Opening the door for a much simpler freeform-module for Kubernetes inside nixpkgs
- etc.

This also serves as a personal excuse for myself a least to get fully onboard with the flake-paradigm.

I hope this proposal can gain traction with NixOS 21.11 as target, making 21.05 the last release with the in-tree Kubernetes module.

Please let me hear your thoughts and concerns.
cc @srhb @saschagrunert @zowoq @blaggacao

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115179
