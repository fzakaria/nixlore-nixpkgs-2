From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops fails to build.
Date: Fri, 05 Aug 2022 10:29:16 +0000
Message-ID: <147034.c1206295627@nixpkgs.nixlore.dev>
In-Reply-To: <147034@nixpkgs.nixlore.dev>
References: <147034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147034#issuecomment-1206295627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOps 1 is effectively end-of-life.

> about NixOps 2.0 with all checkboxes ticked

That issue does not include critical usability problems present in master.

To quote my response to another issue:

All maintenance to the NixOps core currently happens on NixOps 2 (master / pre-release), because of the project's limited resources.
NixOps 1 relies on python 2.7, so maintaining it is not feasible with the NixOps project's limited resources.
Please consider helping with maintenance and testing, or donate to https://opencollective.com/nix-deployments. This fund currently supports reviews and fixes on master. Donations greatly increase our ability to get things merged and work towards a functional NixOps 2 release.
