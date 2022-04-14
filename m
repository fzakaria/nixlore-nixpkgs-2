From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 14 Apr 2022 09:34:32 +0000
Message-ID: <161977.c1098932959@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1098932959
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 @vbgl I thought the problem of CI failure because of the nonfree specifics of compcert was solved at somepoint... do my memory fail me? How do we run tests for versions of Coq lower than the ones handled in the toolbox? 

Indeed this PR would be ready if I could test it on all named `coqPackages` alternatives.
For now I have to run the build on my computer and fix some failures e.g. [this one](https://github.com/NixOS/nixpkgs/pull/161977/files#diff-97a4521970ba6095f3060aefcec389df1705480c844d7d5bfc88e26de1f11a9eR31-R34) note BTW that the failure is unrelated to my change, but solely related to the fact there is both a tag and a branch with the same name but not at the same commit in the coqhammer repo.... :disappointed: 
But the approach of debugging by running tests on my laptop and its limited CPU and memory does not scale...
