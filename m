From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] remove many unused inputs; amule, python27Packages.requests: mark broken; Revert "qemu: guard desktop file removal"
Date: Thu, 04 Mar 2021 07:35:50 +0000
Message-ID: <114768.c790391421@nixpkgs.nixlore.dev>
In-Reply-To: <114768@nixpkgs.nixlore.dev>
References: <114768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114768#issuecomment-790391421
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

This is quite frankly unacceptable. Just blindly marking a package like `python2Packages.requests` as broken needs a _very_ thorough explanation and discussion.
Bundling it up with a bunch of other seemingly unrelated stuff makes it even worse. This PR should never have been merged.
You need to deal with the fallout from this.

I have a few questions:
- Did you consider the implications of what packages you are breaking (you broke `nixops` for one)
- Did you even look into actually _fixing_ the problem instead of just sweeping it under the proverbial rug?
