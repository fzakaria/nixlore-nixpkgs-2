From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: switch from OCE to OCC
Date: Tue, 25 Apr 2023 13:36:08 +0000
Message-ID: <217542.c1521803852@nixpkgs.nixlore.dev>
In-Reply-To: <217542@nixpkgs.nixlore.dev>
References: <217542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217542#issuecomment-1521803852
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @GenericNerdyUsername and @Wulfsta . sorry for the long wait. i have just gotten around to test your branch `elmerfem-occ`. It compiles correctly ~~but it only seems to build and install the solver-part of the package. ElmerGUI is missing entirely in my attempt. From my vantage point it would be a bad idea to merge the PR as-is.~~

EDIT: I see your comment. But then i'd really wait for the next release until merging this. As long as the OCE-based variant still works, i'd stick with it. As soon as ElmerGUI makes a release that builds again, i would merge. I would refrain from upgrading from deprecated at the cost of halving the available features. Imho this is just too expensive from a user-experience perspective.
